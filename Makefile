# make          STLs (one per color) and colored 3MFs (one per printed piece, one part
#               per color) for every variant:
#                 standard (148 mm, exit-poll LED bar)   stl/         3mf/
#                 narrow   (120 mm, exit-poll LED bar)   stl/narrow/  3mf/narrow/
#                 slim     (115 mm, lightr 10x54 bar)    stl/slim/    3mf/slim/
# make lint     evaluate every part of every variant with warnings treated as errors
#
# Colored 3MFs need an OpenSCAD dev snapshot; 2024.10 and older write the
# pieces without their colors. To use the Docker image:
#   make OPENSCAD="docker run --rm -u $$(id -u):$$(id -g) -v $$PWD:/work -w /work openscad/openscad:dev openscad"

OPENSCAD ?= $(shell command -v openscad 2>/dev/null || \
                    echo /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD)
BACKEND  ?= --backend=Manifold
SRC      := case.scad
PARTS    := tub tub_trim bezel bezel_trim lens
PIECES   := tub bezel
VARIANTS := standard narrow slim

STD_STLS := $(PARTS:%=stl/%.stl)
NAR_STLS := $(PARTS:%=stl/narrow/%.stl)
SLM_STLS := $(PARTS:%=stl/slim/%.stl)
STD_TMFS := $(PIECES:%=3mf/%.3mf)
NAR_TMFS := $(PIECES:%=3mf/narrow/%.3mf)
SLM_TMFS := $(PIECES:%=3mf/slim/%.3mf)
STLS     := $(STD_STLS) $(NAR_STLS) $(SLM_STLS)
TMFS     := $(STD_TMFS) $(NAR_TMFS) $(SLM_TMFS)

STL_CMD  = @mkdir -p $(@D); $(OPENSCAD) $(BACKEND) --hardwarnings --export-format binstl
TMF_CMD  = @mkdir -p $(@D); $(OPENSCAD) $(BACKEND) --hardwarnings --enable=lazy-union
# join the per-color objects into one multi-part object (core 3MF components)
ASSEMBLE = @python3 tools/assemble_3mf.py $@ $* $(PARTS_$*)
PARTS_tub   := tub tub_trim
PARTS_bezel := bezel bezel_trim lens

.PHONY: all stl 3mf lint clean
.DELETE_ON_ERROR:

all: stl 3mf
stl: $(STLS)
3mf: $(TMFS)

$(STD_STLS): stl/%.stl: $(SRC)
	$(STL_CMD) -D 'variant="standard"' -D 'part="$*"' -o $@ $<
$(NAR_STLS): stl/narrow/%.stl: $(SRC)
	$(STL_CMD) -D 'variant="narrow"' -D 'part="$*"' -o $@ $<
$(SLM_STLS): stl/slim/%.stl: $(SRC)
	$(STL_CMD) -D 'variant="slim"' -D 'part="$*"' -o $@ $<

$(STD_TMFS): 3mf/%.3mf: $(SRC) tools/assemble_3mf.py
	$(TMF_CMD) -D 'variant="standard"' -D 'part="$*_multi"' -o $@ $<
	$(ASSEMBLE)
$(NAR_TMFS): 3mf/narrow/%.3mf: $(SRC) tools/assemble_3mf.py
	$(TMF_CMD) -D 'variant="narrow"' -D 'part="$*_multi"' -o $@ $<
	$(ASSEMBLE)
$(SLM_TMFS): 3mf/slim/%.3mf: $(SRC) tools/assemble_3mf.py
	$(TMF_CMD) -D 'variant="slim"' -D 'part="$*_multi"' -o $@ $<
	$(ASSEMBLE)

lint:
	@mkdir -p build
	@for v in $(VARIANTS); do for p in assembly tub_multi bezel_multi $(PARTS); do \
		echo "lint variant=$$v $$p"; \
		$(OPENSCAD) --hardwarnings -D "variant=\"$$v\"" -D "part=\"$$p\"" -o build/lint.echo $(SRC) || exit 1; \
	done; done

clean:
	rm -rf build
