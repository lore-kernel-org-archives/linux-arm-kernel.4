Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B20606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AviD4ZJT;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K/7T7Bw3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=; b=AviD4ZJTrZ0uLr
	EiY63J6wrMlHmjlBWKie532Np2o/htUp3JdW2AAOK2jJlMQKRUz+ZHBu+p8UlGgC5bG/3Bee7p/pi
	+AbYKDT7hV++sOa5sij8P3XziIFTTke1/T5szMXHZPb/kt7YLL4XBC7gs7PfyOmy+/iDMUARZDvF3
	Gfu9wBljH0FCPfhNK58LD+uxxAW1qO/p/6dY1mcqs0I5qOJiQJgHwoiJ121DdcP/YizQaWc5PydUp
	0gyXudLK5r67oDvZ5OYKZyBuIHTiEUyvbgJAD6yrJuo0fcxzFRt3wIZulnL20FOu/F8XQA5TDVlDs
	HjnFkTr53lozY7LGIZ/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJyB-00000007AM5-1Rbe;
	Tue, 01 Dec 2026 09:16:15 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJy5-00000007AKM-3A0Z
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:16:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116566;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
	b=K/7T7Bw3Z8F0ku70pU2+xauPXsni4gTJy7qW9NOXnHaLBCCEN5yLsXzK7e5Mjgzoa542HM
	yEr5GI4XpcmqdxYX9ch/r67ZFYM55uwILfHQrFaeSOlA0n0ywnwGlHZ6vshZvGM/F1Zn1o
	2ktHZWxTu3RDqSqkDzeRJy8+kbk6kjY=
X-MC-Rep: binary re single
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-2StaHI_aOEenZUvsssPbYA-1; Tue, 1 Dec 2026 09:16:05 +0000
X-MC-Unique: 2StaHI_aOEenZUvsssPbYA-1
X-Mimecast-MFC-AGG-ID: 2StaHI_aOEenZUvsssPbYA_1796116564
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3adf04b1c28so8018851fa.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:16:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116564; x=1796721364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4pI1YWzfD3A250xPKIOx18WDk9dImfQbKIU/JcrV+A=;
        b=IijdVM8YpIuYBcm8d61qtFf3wbAVySaZ+l5dxF/Pfb0TZG3wxz9uC75zW56Q6Pu9Q4
         x4O8Q/g+l0gOhTlamvEh7cp6N7097H8XHrvmggEh7WtE2RB/X0njE9HEWaj3BVvlT/co
         ByiJ0FHo0HY5taK5NtqGK6QzhftFmx0Z+f5FS+QFQdaGH7hDTTMO+zF9WR5M01jHswFF
         vql7kPGZFKHm2nQ8Iko1b3yCIACDtqJHNopzvYgqwItHMhIkqAEfh9Omzt6G0L5SXKIb
         gfpMA+PdcXi9ApFjqeGrpd2akLylR8L5aNYOZ3qNuoUkwnp7LgzyYchJoqtrN5/6554V
         cIow==
X-Forwarded-Encrypted: i=1; AL+hErGFV8WFIf9FXElzha3LZL6h9kUDkx5+X01MQ9+5A9sGFzGWaV5b9wpYcBWCROiY/B1gQpEkwlx5OX52iiPBpqCi@lists.infradead.org
X-Gm-Message-State: APuU4Z+Bk2K1mzIgfCA9QaGW82Uq2VvWY0rejDXOdSCgCvVya253BY17
	yM5oW5NYhKG30dyNCqcesorpH+uqBUqIdc/9wFIXazZT9nAMf+WA7kgbK+FoUM66UrKaqSB1MMG
	kyqfF+sFt8axT7zgMyRUfGdyWnF/OwuJEhbhSIsi4w3KKKo3xs0rl+CSfPeUm9jGy9CFM3p8SWQ
	EB4DRQaulOaBVe1J3ZtGBu+vy6EJt2JFZEyHDiHKDjV44RfjFRQuw=
X-Gm-Gg: AZFdTZd/VhAwiYtODpfjSk22u9wR9aYifKBo2TjM9A6aPxECjBb/U5HaNsLET6pooOC
	N9KkChATpeFg5QxYbokzoXylIvZsQfoYUWpDUTFaJCQWDFO7Cf/YtSWjWxPzHq9IkRi6jISNryq
	aKJ0f/ES2WP/bpcNzr5fLnGDFaQzOZXquibldrK9JG31SocJQMTxEDdX4a
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id 2adb3069b0e04-5c1bc76a33fmr13941449e87.2.1796116563969;
        Tue, 01 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr13941429e87.2.1796116563420; Tue, 01 Dec 2026
 01:16:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261105-nxp-stm-fixes-v3-0-8129b912e74b@redhat.com> <c160d4a6-9b47-4591-bfc1-98509e792f80@oss.nxp.com>
In-Reply-To: <c160d4a6-9b47-4591-bfc1-98509e792f80@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Tue, 1 Dec 2026 10:15:52 +0100
X-Gm-Features: Aa3M54qKOwyIcc2Nk8yFsn77twYlFRSmzG-nyNdcchNBpQ6JGqYQO8s1tVmniJE
Message-ID: <CALE0LRvTpAQ2kT1KK-Qjq4yMzwQSuR72AMDwr4Wdgi2em4Jfcg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Fix NXP STM clockevent bugs causing lockups
To: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.nxp.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev, 
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>, NXP S32 Linux Team <s32@nxp.com>, stable@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ztn938OQAxY6t5E8cmLzLGtd8pfYb9YbwWidrZ9bkLw_1796116564
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_011609_866905_872E05D2 
X-CRM114-Status: GOOD (  48.35  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Just a gentle ping on this series. Khristine has successfully tested
v3 on S32G hardware with heavy stress loads [1], and looks stable.

Please let me know if these patches look good or if any further
adjustments are needed for-rc / fixes.

Thanks,
   Enric

On Fri, Nov 6, 2026 at 9:43=E2=80=AFAM Khristine Andreea Barbulescu
<khristineandreea.barbulescu@oss.nxp.com> wrote:
>
> On 11/5/2026 10:18 AM, Enric Balletbo i Serra wrote:
> > This series fixes three bugs in the NXP STM clocksource driver that can
> > cause soft lockups and missed timer events, particularly visible on
> > PREEMPT_RT kernels running on S32G platforms.
> >
> > The NXP STM generates an interrupt only on an exact match between the
> > counter and the comparator registers. If the counter passes the
> > programmed value before the comparator takes it into account, the match
> > is missed and the hardware must count through all 2^32 ticks (~32.2s at
> > 133 MHz) before firing again, causing soft lockups.
> >
> > Two independent bugs made that possible:
> >
> >   - The overshoot check in set_next_event() only detected a counter
> >     wraparound, not the counter advancing past the programmed value
> >     during the read/write sequence.
> >
> >   - The channel-enable write at the end of set_next_event() lands after
> >     the overshoot check. If the counter passes the programmed value
> >     before the enable write takes effect, the check has already passed
> >     and the match is missed. No min_delta can close that window.
> >
> > Patch 1 fixes max_delta: on 64-bit platforms, ULONG_MAX exceeds the
> > hardware's 32-bit compare register width, making it possible to program
> > an unreachable compare value.
> >
> > Patch 2 replaces the broken overshoot check with a margin based
> > comparison following the pattern of hpet_clkevt_set_next_event(), and
> > derives the minimum programming delta from that margin.
> >
> > Patch 3 keeps the compare channel armed for the whole ONESHOT operation
> > and manages it from the state callbacks, like the HPET driver does, so
> > that the comparator write is the last hardware access of the programmin=
g
> > path and is covered by the overshoot check.
> >
> > With this in place, any delay of the programming sequence - however
> > long the accesses to the timer module are stalled - degrades to a
> > -ETIME retry by the clockevents core instead of a 32-bit wraparound
> > stall.
> >
> > Measurement procedure for the overshoot constants
> > --------------------------------------------------
> >
> > Both constants (STM_MIN_CYCLES and STM_MIN_PROG_DELTA) are sized from
> > measurements on S32G, collected with temporary instrumentation on
> > compare channel 1 (which the driver never touches):
> >
> >   - A write-to-match sweep programs the comparator at CNT + n for
> >     increasing n and measures how far the counter advances between the
> >     ordering read and the comparator write taking effect. Targets
> >     within ~32 ticks are never reachable (the write needs at least
> >     that long to land) and the window grows beyond ~256 ticks under
> >     bus stress. No misses were seen at larger targets, so the landing
> >     window is bounded on this platform. STM_MIN_CYCLES =3D 512 keeps a
> >     factor of two on the observed tail.
> >
> >   - Tracking the read/write/read round trip of set_next_event() under
> >     the lockup reproducer (stress-ng matrix/memthrash plus 1ns
> >     clock_nanosleep hammers) shows a worst case of 574 counter ticks
> >     (~4.3us at 133 MHz), against ~146 ticks (~1.1us) without load.
> >
> > The minimum programming delta must absorb the worst case round trip and
> > still leave STM_MIN_CYCLES to the event when it reaches the check,
> > otherwise a minimum delta program fails deterministically and spins in
> > -ETIME retries (CONFIG_GENERIC_CLOCKEVENTS_MIN_ADJUST is not selected
> > on arm64). 574 + 512 exceeds the HPET-derived 1.5 * STM_MIN_CYCLES =3D
> > 768, so that factor does not cover this platform; use
> > STM_MIN_PROG_DELTA =3D 3 * STM_MIN_CYCLES =3D 1536 ticks (~11.5us), whi=
ch
> > covers the measured worst case with headroom.
> >
> > Reproducer
> > ----------
> >
> > The lockup can be reproduced on an unpatched S32G board with:
> >
> >   # ./trigger_lockup &
> >   # stress-ng --matrix 0 --memthrash 0 & dmesg -w | grep -i "soft locku=
p"
> >
> > Where trigger_lockup.c is:
> >
> >   #define _GNU_SOURCE
> >   #include <stdio.h>
> >   #include <stdlib.h>
> >   #include <time.h>
> >   #include <pthread.h>
> >   #include <sched.h>
> >   #include <unistd.h>
> >
> >   void *timer_hammer(void *arg) {
> >       long cpu =3D (long)arg;
> >       cpu_set_t cpuset;
> >       CPU_ZERO(&cpuset);
> >       CPU_SET(cpu, &cpuset);
> >       pthread_setaffinity_np(pthread_self(), sizeof(cpu_set_t), &cpuset=
);
> >
> >       /* Request 1 ns to force the kernel to clamp to min_delta (2 us) =
*/
> >       struct timespec req =3D { .tv_sec =3D 0, .tv_nsec =3D 1 };
> >
> >       while (1) {
> >           clock_nanosleep(CLOCK_MONOTONIC, 0, &req, NULL);
> >       }
> >       return NULL;
> >   }
> >
> >   int main(void) {
> >       long ncpus =3D sysconf(_SC_NPROCESSORS_ONLN);
> >       pthread_t threads[ncpus];
> >
> >       printf("[+] Hammering hrtimers with minimal deltas across %ld cor=
es...\n", ncpus);
> >       printf("[+] Check dmesg for: 'BUG: soft lockup - CPU#... stuck fo=
r 32s!'\n");
> >
> >       for (long i =3D 0; i < ncpus; i++) {
> >           pthread_create(&threads[i], NULL, timer_hammer, (void *)i);
> >       }
> >
> >       for (long i =3D 0; i < ncpus; i++) {
> >           pthread_join(threads[i], NULL);
> >       }
> >       return 0;
> >   }
> >
> > The soft lockup trace looks like:
> >
> >   watchdog: BUG: soft lockup - CPU#1 stuck for 32s! [swapper/1:0]
> >   Modules linked in: nft_ct nft_fib_inet nft_fib_ipv4 nft_fib_ipv6 nft
> >    nft_masq nft_chain_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_=
ipv4
> >    nf_tables veth bridge stp llc rfkill binfmt_misc nls_ascii nls_cp437=
 vfat
> >    fat ina2xx rtc_pcf85063 regmap_spi micrel phy_package aquantia crc_i=
tu_t
> >    ci_hdrc_imx dwmac_s32 crct10dif_ce ci_hdrc ghash_ce sha2_ce sha256_a=
rm64
> >    sha1_arm64_ce udc_core stmmac ulpi phy_generic pcs_xpcs usbmisc_imx
> >    phylink ptp pps_core i2c_imx fsl_edma virt_dma flexcan can_dev s32g_=
wdt
> >    watchdog sch_fq_codel drm fuse drm_panel_orientation_quirks nfnetlin=
k
> >    dmi_sysfs ipv6
> >   CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G               X   ---=
---  ---   6.12.0-274.el10iv.aarch64 #1 PREEMPT_RT
> >   Tainted: [X]=3DAUX
> >   Hardware name: Unknown Unknown Product/Unknown Product, BIOS 2022.04-=
15.el10_4 04/01/2022
> >   pstate: 60000005 (nZCv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=3D--)
> >   pc : default_idle_call+0x3c/0x170
> >   lr : default_idle_call+0x30/0x170
> >   sp : ffff80008011bdd0
> >   x29: ffff80008011bdd0 x28: 0000000000000000 x27: 0000000000000000
> >   x26: 0000000000000000 x25: 0000000000000000 x24: 0000000000000000
> >   x23: 00000000000000c0 x22: ffff0008803ac840 x21: ffff0008803ac840
> >   x20: 0000000000000000 x19: 0000000000000000 x18: 0000000000000000
> >   x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> >   x14: 003369266b813144 x13: 0000000000000000 x12: 00000000000002eb
> >   x11: 00000000000000c0 x10: 00000000000010a0 x9 : ffff800080350ff4
> >   x8 : ffff0008803ad940 x7 : 0000000000000000 x6 : 0000000000000000
> >   x5 : 0000000000000004 x4 : 000000000c1c684 x3 : 0000000000000001
> >   x2 : ffff0008803ac840 x1 : ffff800081712628 x0 : 0000000000000001
> >   Call trace:
> >    default_idle_call+0x3c/0x170 (P)
> >    cpuidle_idle_call+0x1a8/0x248
> >    do_idle+0xa4/0x118
> >    cpu_startup_entry+0x3c/0x50
> >    secondary_start_kernel+0x124/0x168
> >    __secondary_switched+0xc0/0xc8
> >   hrtimer: interrupt took 7246 ns
> >
> > Signed-off-by: Enric Balletbo i Serra <eballetb@redhat.com>
> > ---
> > Changes in v3:
> > - Code review and commit message editing assisted by Claude:claude-opus=
-4-6.
> > - Rework the overshoot check following review feedback on v2: replace
> >   the signed <=3D 0 comparison with a margin based check in the style o=
f
> >   hpet_clkevt_set_next_event(), and derive min_delta from the margin
> >   (3 * STM_MIN_CYCLES) instead of increasing it to a fixed 20us.
> > - Add a new patch which keeps the compare channel armed during the
> >   whole ONESHOT operation instead of enabling it on every event: the
> >   trailing channel-enable write was a posted write landing after the
> >   overshoot check, which no min_delta could compensate for.
> > - Size the margin constants from measurements on S32G instead of the
> >   estimated timings.
> >
> > Changes in v2:
> > - Update the code comment in nxp_stm_clockevent_starting_cpu() and the
> >   commit message: clarify that 20us prevents repeated -ETIME retry
> >   latency, removing the misleading reference to 32s wraparounds.
> > - Link to v1: https://lore.kernel.org/r/20261026-nxp-stm-fixes-v1-0-20a=
64a4ea454@redhat.com
> >
> > ---
> > Enric Balletbo i Serra (3):
> >       clocksource/drivers/nxp-stm: Fix max_delta overflow on 64-bit pla=
tforms
> >       clocksource/drivers/nxp-stm: Fix overshoot detection in set_next_=
event
> >       clocksource/drivers/nxp-stm: Arm the compare channel from the sta=
te callbacks
> >
> >  drivers/clocksource/timer-nxp-stm.c | 101 +++++++++++++++++++++++-----=
--------
> >  1 file changed, 65 insertions(+), 36 deletions(-)
> > ---
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > change-id: 20261023-nxp-stm-fixes-ab0163517e6f
> >
> > Best regards,
>
> Hi Enric,
>
> Tested v3 on S32G399A-RDB3:
> - trigger_lockup reproducer from the cover letter with stress-ng
>   (matrix/memcpy/vm) for 30 min: no soft lockup or RCU stall
> - stress-ng timer/timerfd stress: all stressors passed
> - all 8 per-CPU STM clockevents register with the expected
>   min_delta/max_delta, each IRQ fires only on its own CPU
>
> Looks good to me.
>
> Tested-by: Khristine Andreea Barbulescu <khristineandreea.barbulescu@oss.=
nxp.com>
>
> Regards,
> Khristine
>

