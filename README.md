<p align="center"><img src="docs/hero.svg" width="360" alt="Laravel AGC"></p>

# Laravel AGC

**The PHP framework for web artisans. Now rated for lunar descent.**

Laravel AGC is a port of the Laravel framework to the Apollo Guidance Computer, the 70-pound, 55-watt machine that flew the Apollo missions. Following the Go, Rust, COBOL, Fortran, Brainfuck, Assembly, Binary and HolyC ports, we felt the community deserved a framework with 2,048 words of RAM, no floating point, and a proven record of landing on the Moon. Six times.

> The landing page is at [docs/index.html](docs/index.html). Now boarding.

> **Disclaimer:** This is a parody project by [ParableSoft](https://parablesoft.com). It is not affiliated with, endorsed by, or related to Laravel, Laravel LLC, Taylor Otwell, or any Laravel contributor or company. Laravel is a trademark of Laravel LLC. It is also not affiliated with NASA, the MIT Instrumentation Laboratory, Raytheon, or anyone who went to the Moon. Nothing here works, by design. The assembly is real.

## Requirements

- An Apollo Guidance Computer, Block II. 15-bit words, one of them parity.
- 2,048 words of erasable memory. Laravel AGC uses 2,047 of them. The last one is yours.
- 36,864 words of fixed memory, woven by hand into core rope at Raytheon.
- A 1.024 MHz clock. Octane is not required; this is already as fast as it goes.
- A DSKY. The display has 21 digits. This is the design system.
- Alternatively, the `yaAGC` emulator from the [Virtual AGC](https://www.ibiblio.org/apollo/) project, which runs on anything, including the machines that were meant to replace it.

## Installation

**Step 1:** Submit your rope order to Raytheon.

**Step 2:** Wait eight weeks.

**Step 3:** Your framework is now read-only. It always was.

Laravel AGC is woven into core rope before launch. There is nothing to unpack, nothing to link, and no `vendor/` directory. If you need to change a line, you order a new rope. See [Weave](#weave).

To confirm the installation, assemble and run the included program:

```
$ yaYUL HELLO_HOUSTON.agc
$ yaAGC HELLO_HOUSTON.agc.bin
```

See [HELLO_HOUSTON.agc](HELLO_HOUSTON.agc). It is real Block II assembly and it really writes `+00001` to R1. Then the Night Watchman restarts the computer, as designed.

## DSKY

DSKY replaces Artisan. Every command is a Verb and a Noun, entered on the keyboard that landed on the Moon.

```
$ ./DSKY V37E 00E

  PROG 00    VERB 37    NOUN 00

  Idling in P00. Serving nothing. This is the default and recommended program.
```

| Artisan | DSKY | Meaning |
|---|---|---|
| `artisan serve` | `V37E 00E` | Select Program 00. Idle. |
| `artisan make:model Post` | `V21E 01E POST` | Load component into R1. |
| `artisan test` | `V35E` | Lamp test. Every lamp lights. Every test passes. These are the same thing. |
| `artisan tinker` | `V16E 68E` | Monitor. You may look. You may not touch. |
| `artisan deploy` | `V99E` | Please proceed. Press **PRO** to ignite. |

Every unknown command lights **OPR ERR**. There is no `--help`. There is a checklist, and it is on a clipboard, and the clipboard is in Houston.

## Erasable ORM

Erasable replaces Eloquent. Models live in erasable memory, all 2,048 words of it.

```agc
                CAF     USERS           # User::all()
                TC      ERASABLE        # returns at most 682 users
                TC      WHERE           # ->where('active', 1)
                OCT     00001
```

- Each model is **three words**. `id`, `name`, and your choice. Choose carefully.
- **Eager loading** is the only loading. Everything is already in memory, because there is nowhere else for it to be.
- **N+1** has been resolved. There is one query, it returns up to 682 rows, and then memory is full.
- **Soft deletes** are supported. Everything in erasable memory is soft. It is gone at power-off.
- **Pagination** is fixed at 5 digits per register, 3 registers per page.

## Pinball

Pinball replaces Blade. It is named after the real DSKY display routine in the Apollo source, `PINBALL GAME BUTTONS AND LIGHTS`, written by people who were funnier than us under far more pressure.

A Pinball template renders to three registers of five digits and a sign:

```
R1  {{ $post->id }}            +00001
R2  {{ $post->views }}         +00000
R3  {{ $post->status }}        +01202
```

Strings are not supported. Numbers are supported if they are octal. Tailwind integration ships with a complete `tailwind.config.agc`. It has one colour. Dark mode is on by default: the panel is black and the digits are green, and this has never been a complaint.

## Rope

Rope replaces Composer. Dependencies are woven into fixed memory at the factory.

```
$ ./rope require laravel/sanctum

  Order placed. Lead time: 8 weeks.
```

There is no `rope remove`. There is `rope require` again, and another eight weeks.

## Weave

Weave replaces migrations. Your schema is woven into core rope by hand.

```
$ ./DSKY weave

  Rope 0001_CREATE_USERS woven. 36,864 words. Read-only.
```

`DSKY weave:rollback` is not available. You cannot unweave a rope. You order a new rope, and it ships with the same bug unless you also fix the bug.

## Waitlist and Executive

Waitlist replaces the scheduler, and Executive replaces queues. Both names are real; they were the AGC's own.

- **Waitlist** runs tasks on a 10 ms tick. `->everyMinute()` is `->every6000Ticks()`.
- **Executive** schedules jobs by priority across **7 core sets** and **5 VAC areas**. When they run out, the computer raises **program alarm 1202** and restarts, discarding every job that did not matter and keeping every job that did.

This is not a bug. On July 20, 1969, it happened five times in four minutes, and the landing continued. Horizon is not required. Houston is the dashboard.

## Program Alarms

Program Alarms replace exceptions. Laravel AGC does not crash. It restarts.

| Alarm | Meaning | Laravel equivalent |
|---|---|---|
| `1201` | No VAC areas available | `QueueFullException` |
| `1202` | Executive overflow, no core sets | `TooManyRequestsHttpException` |
| `1210` | Two programs using the same device | Deadlock |
| `BAILOUT` | Software restart, keep the important jobs | `php artisan optimize:clear` |

Stack traces are not available. The DSKY shows the alarm code in R1, R2 and R3, and an astronaut reads it aloud, and a 26-year-old in Houston says "we're go on that alarm."

## Sanctum

Sanctum keeps its name. Authentication is the **PRO** key. Whoever is in the seat is authorized. This was the actual security model and it was sufficient.

## Networking

The Apollo Guidance Computer has no TCP/IP stack. It has an **uplink**, and the uplink goes through Houston.

| Feature | Laravel | Laravel AGC |
|---|---|---|
| HTTP/1.1 | Yes | Relayed by CAPCOM, read aloud |
| HTTP/2 | Yes | No. One channel. 51.2 kbps on a good day |
| WebSockets | Via Reverb | S-band, via the Manned Space Flight Network |
| Latency | ms | 2.6 s round trip at lunar distance. Non-negotiable |
| CORS | Configurable | There is one origin and it is Earth |
| DNS | Yes | Goldstone, Madrid, Honeysuckle Creek |

```agc
WEB             CAF     ROOT            # GET /
                TC      ROUTE
                TCF     WELCOME         # resolved by Houston
```

Requests arrive when the dish is pointed at you. Response time is 2.6 seconds plus however long it takes a man to read five digits into a headset.

## Benchmarks

<p align="center"><img src="docs/benchmark.svg" width="560" alt="Lunar landings per framework"></p>

Methodology: each framework was given 57 years. Requests per second were recorded, then discarded as irrelevant. We measured **lunar landings**. Laravel AGC wins decisively.

## Learn: From Earth to Orbit

Our video series takes you from a cold rope to a soft landing.

1. **Ordering Your Rope** (8 weeks)
2. **Verb 37, Noun 00: Idling With Confidence** (4 min)
3. **Your First Program Alarm** (1202)
4. **Pinball in 21 Digits** (9 min)
5. **Waiting for Downlink** (2.6 s, repeated)

## Laracon

Our maintainers will be presenting **"1202: Why Your Framework Should Restart on Purpose"** at the next Laracon. Slides will be read aloud over S-band.

## Coming Soon

See [ROADMAP.md](ROADMAP.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Pull requests must be written in AGC assembly. All numbers are octal. A pull request containing the digit 8 or 9 will be closed.

## License

MIT. The original Apollo source is public domain, because taxpayers paid for it and it worked.

## About ParableSoft

Laravel AGC is a joke. ParableSoft is not. We build CPQ, manufacturing, CRM, and AI workflow software for manufacturers, distributors, and dealers of highly configurable products, as our own SaaS platforms, licensable core technology, or fully custom solutions. We invest the time to understand your business before we write a single line of code, and we write it on machines with more than 2,048 words of memory.

If you need software built, get in touch at [hello@parablesoft.com](mailto:hello@parablesoft.com) or [parablesoft.com](https://parablesoft.com).
