Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D4B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V0e+KekA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kU2ttmiT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w+hzEz8AfesVrdqn7M5bmcmMAkyxafPDU8mkQXk13Jw=; b=V0e+KekA1IZsMb+U49YUjPJyND
	noqLVX2aI7fsCkLY+07nFcIO2djURbo+754dS4gPx+kYOLtBZR3VGzVg6onnljjyoCGUZ0NctICe7
	1Bqx6xMe2EhZ6qPSxqH/lMUyKmRia278ZnUkgGr7xAdh6YWik2Jz+aUSzkq4h0vWRaEfWo6G7ZuFt
	FRAE2DCDv4dCuKTC0Bual7N9SRCS9I3ht514w0DiijY/fjwYBqhClB/TYD0n8wEDSN8z2UyETm9Ef
	WwcpBLg4CBp5nCMzGrxbvH7JZDVAZKsUYGxxk6msKpbaIEz8ybMZfYn599K14X3R7DdoUsrX3kT6Y
	UbenAaqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPM8-00000008SvO-0rJr;
	Tue, 01 Dec 2026 15:01:20 +0000
Received: from mail-ed1-x547.google.com ([2a00:1450:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPM4-00000008Sug-41tp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:01:18 +0000
Received: by mail-ed1-x547.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb766so2505490a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137274; x=1796742074; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w+hzEz8AfesVrdqn7M5bmcmMAkyxafPDU8mkQXk13Jw=;
        b=kU2ttmiTKw98MjwoDAemPAL1VcIna61vIEiKm9P+yuQOHyEwuy/qInRlTVbbdbZygB
         zGntnIQuMD6YY9h7WmHWZKJ4sRCwK8N24zwkiRwz0SDGq5+gbm3QfsccImBlYIszMuzv
         AIjhv4mzHHaXF9c+b/bW+9zuGptIK6nmep3IhwWCSkdNrbki/ErSdcNCB5oggWBAnA/I
         I3pTwnkUE6p7j4Hp+U4xmZbTKadsGxx/uBwTQl/0sC7jl3zxbH9R0gd/UldilAJ73Qte
         r0pBzH3aaCApuHs4fFKSuNUgnIwA1C4PtdsOsveE3cWcGs64F1Vg32dlRvqTh2jALHjI
         mk7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137274; x=1796742074;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w+hzEz8AfesVrdqn7M5bmcmMAkyxafPDU8mkQXk13Jw=;
        b=ivP1+zOBUS6VdVTSRII57v1wMbNacRNEfC2KQ7JEsM7GdN6KK72HbnZ8HDONYth9RS
         Xsv3YdqMejA7lhI9iKTSRFsfnezjQiiMS2+H0TQc+7msjuJelCCaUP5HhucDw2KTYHAI
         VB7fu/pvwboq648vdXwRCVidjf5Weh5xaD++dFLXS73bmkYLrTCyKq5oCSDJtCfzjpUE
         I53wHQhiVe2hjvWIfclwzytibeOxMZCM9IEJnN/Btapr5xNxCRbzAb0W+EThEGMAoorL
         XrcBnN42uYbP9Kw/SYEDm88W3i3qg9235E5Jlg268ihRoXhaF4jrsfkDHP/YV2c/t1n4
         Anrw==
X-Forwarded-Encrypted: i=1; AL+hErG3p8/DwF4n8hdD1mvCPsuuuZDsnQpit2i9QuaSqKr0i8azxGTtXFMWitE1Kavy1uy2wUyPrL6FLaDuh+0LkFdF@lists.infradead.org
X-Gm-Message-State: APuU4Z/lGV1SYJtctJX8p5Ypqa28uHIzvFqp9vDeQkn/U/bEhqdcK7oB
	gfoEphiyCh1mLx/GNsDsJq6NM2uqF0SjLD/61mKcBHLUFX2UGt3z1qhEXHp1BuSGQievl0K1C0E
	LEA==
X-Received: from edqv25.prod.google.com ([2002:aa7:d819:0:b0:6bb:6d68:fcc8])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:4407:b0:6bb:b89:8ee1
 with SMTP id 4fb4d7f45d1cf-6bb0b899014mr17100801a12.41.1796137263848; Tue, 01
 Dec 2026 07:01:03 -0800 (PST)
Date: Tue, 01 Dec 2026 16:00:51 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACPhDmsC/2XMQQ7CIBCF4asQ1pIw0FLlKqYLaKc6C1oEbEya3
 l20Cxcu/5e8b+MZE2Hmlm084UqZlrkGnBgf7m6+oaCxNldSGQB1EaGgiK7uSywUhDfG6M5L36i
 O11NMONHrC177oxM+ntUtx/hjLftHXSQxqXPrWmgmcKNd4aN6l1EMSwhULJOgsPGDBNSa9/v+B r1iVyHEAAAA
X-Change-Id: 20261129-mte-page-optim-b66637b0b427
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-optim-v1-0-322b9e4096c7@google.com>
Subject: [PATCH 0/5] Optimize the MTE page tagging API
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_070117_046375_8C4CE510 
X-CRM114-Status: GOOD (  18.29  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my previous generalization of the API [1])

This series aims to speed up the MTE page-tagging functions, to improve
performance of tagged memory allocation and, once it starts using it,
page-based KASAN poisoning.

It achieves this as follows:

- patch 2 replaces STZ2G with STZGM when DCZID_EL0.DZP=3D1, which behaves
  better on every MTE-capable Tensor core, expect for older Cortex-A5xx
- patch 3 unrolls the loops 2x and removes the branch-per-page by moving
  the per-page loop into the ASM routines. This helps the in-order cores
- patch 5 selects between the DC and always-available altertive with a
  static branch

Note that DC GVA is not used by this series, as it introduces great
gains on the little cores but also regressions. I'll do that in a
separate series once the mitigations to the regressions have also been
merged. At that point, the tag-only routine will also make use of the
ARM64_HAS_DC_ZVA cpucap introduced for patch 5.

Here are the per-call speedups I measure, when called on a single page:

 (cache=3Dwarm)        mte_tag_pages(1)           mte_clear_pages(1)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[SoC:CPU]Model      DZP=3D0         DZP=3D1         DZP=3D0         DZP=3D1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[G3:3]A510       1.31-1.32x      1.31x       0.94-0.96x      0.97x
[G4:3]A520         1.73x         1.73x         0.96x           ~
[G5:1]A520       1.72-1.76x    1.73-1.77x    0.93-1.00x    1.02-1.04x
[G3:7]A715         1.28x         1.28x       1.17-1.18x    2.35-2.37x
[G4:6]A720       1.37-1.42x    1.39-1.46x    1.22-1.32x    2.46-2.48x
[G5:4]A725       1.30-1.35x    1.29-1.36x    1.24-1.29x    2.36-2.37x
[G5:6]A725       1.32-1.34x    1.31-1.38x    1.26-1.30x    2.38-2.41x
[G6:1]C1-Pro     1.20-1.23x    1.18-1.22x    1.10-1.17x    2.09-2.15x
[G6:5]C1-Pro     1.20-1.24x    1.18-1.21x    1.08-1.13x    2.11-2.20x
[G3:8]X3           1.16x       1.15-1.17x      1.16x       2.31-2.33x
[G4:7]X4         1.17-1.18x    1.16-1.18x    1.16-1.17x      2.09x
[G5:7]X4         1.15-1.18x    1.16-1.17x    1.15-1.17x    2.08-2.09x
[G6:6]C1-Ultra   1.14-1.22x    1.16-1.18x    1.15-1.23x    9.56-9.57x
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

 (cache=3Dcold)        mte_tag_pages(1)           mte_clear_pages(1)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[SoC:CPU]Model      DZP=3D0         DZP=3D1         DZP=3D0         DZP=3D1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[G3:3]A510         1.10x         1.10x           ~           0.91x
[G4:3]A520         1.11x         1.11x         1.03x         0.94x
[G5:1]A520       1.02-1.03x      1.03x           ~             ~
[G3:7]A715           ~             ~             ~             ~
[G4:6]A720           ~             ~             ~             ~
[G5:4]A725       1.02-1.03x        ~             ~         0.93-0.94x
[G5:6]A725         1.03x       1.02-1.03x    1.02-1.03x    0.93-0.95x
[G6:1]C1-Pro         ~             ~         0.96-1.02x    0.93-0.95x
[G6:5]C1-Pro         ~             ~         0.97-0.99x    0.94-0.96x
[G3:8]X3         0.88-0.90x    0.87-0.91x    1.01-1.05x    0.96-0.99x
[G4:7]X4         1.39-1.45x    1.35-1.40x    1.32-1.50x    1.33-1.50x
[G5:7]X4         1.02-1.03x      1.03x           ~             ~
[G6:6]C1-Ultra   3.59-3.81x    2.88-4.22x        ~         4.88-5.04x
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

At higher page counts, the Cortex-A5xx keep their gains from the unroll
on warm pages (~1.15-1.60x at 4x4K pages) and assymptotically reach
~1.10x gains on larger (or cold) ranges, measure up to 512x4k pages.
On the Cortex-A7xx/X3/X4 and C1-Pro, the STZGM gains remain at ~1.6-2.2x
for 4x4k warm pages, and ~1.3-1.6x for Cortex-A7xx/X3 and ~1.9-2.6x for
Cortex-X4 at 512x4k "warm" (non-L1) pages.

The gains on the C1-Ultra from both unrolling and STZGM are spectacular,
likely because it now reliably enters write streaming mode and stops
stalling on cache misses: mte_tag_pages() is still ~1.1-1.15x faster on
4x4k cold pages but most impressive is mte_clear_pages() under DZP=3D1
being ~10x faster on 4x4k warm pages, ~23x on 512x4k "warm" pages, ~25x
on 4x4k cold pages and ~29x on 512x4k cold pages.

Methodology for measuring function-level speedups:

- This series was profiled on Google Tensor G3 through G6, running the
  Android Common Kernel (branch android16-6.12). Unfortunately, all were
  pre-production devices. Although I am fairly confident in the 'warm'
  results, I recommend taking some 'cold' results with a grain of salt,
  as they might not accurately represent actual production devices. It's
  worth noting that all of the evaluated CPUs were Arm designs and I
  would appreciate confirmation that the results presented here carry
  over to other microarchitectures.

- Per-commit improvements were measured by loading variants of the
  functions with and without the change under test. They were called
  repeatedly and their execution timed, each iteration interleaving them
  at random and using one of 16 separately allocated tagged buffers
  (assumed scattered around memory, to alleviate channel interference).
  Before each run, the D-cache entries for the buffer were populated
  through accesses ("warm") or tags and data invalidated ("cold"). These
  were measured across multiple insmods (to reduce code placement
  impact), with the task pinned, IRQs masked, the CPU pinned to the
  mid-point of its OPP range, while DSU and DDR were pinned at 100%.

- Every device had DCZID_EL0.DZP=3D0 so the DZP=3D1 fallbacks were tested b=
y
  adding a mask to each MRS, provided to the module at insmod (i.e. not
  optimizable by the compiler), with only one value passed per insmod,
  as the branch predictors were otherwise impacting the measurements.

- Function execution time is measured through PMCCNTR_EL0 samples.
  Specifically, the execution included no DSB before the post-run sample
  (only ISB). This is because I wanted to measure function-level CPU
  latency, not HW properties. In real-world scenarios, I am assuming
  that the code after the execution of these high-bandwidth calls will
  statistically have a significantly lower store rate. Therefore, under
  these conditions, implementations that manage to "pack" the CPU
  writeback queue are favored as they permit the CPU to already execute
  what follows. A DSB would add an artificial stall to that execution.

- Most commits in this series (and the tables above) report speedup
  ranges; those represent one standard deviation around the mean of the
  paired-observation speedup ratios (old over new version) between their
  interquartile means (IQM), measured across 10 insmods each of 2000
  executions, interleaved as described above.

[1]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (5):
      arm64: Factor out macros in MTE assembly routines
      arm64: Use STZGM in __mte_tag_clear_page()
      arm64: Unroll 2x and align mte_tag_*pages() loops
      arm64: cpufeature: Add cpucap for DCZID_EL0.DZP
      arm64: Use ARM64_HAS_DC_ZVA for MTE page tagging

 arch/arm64/include/asm/mte-tagging.h | 20 ++++----
 arch/arm64/kernel/cpufeature.c       | 14 ++++++
 arch/arm64/lib/mte.S                 | 91 ++++++++++++++++++++++++--------=
----
 arch/arm64/tools/cpucaps             |  1 +
 4 files changed, 86 insertions(+), 40 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261129-mte-page-optim-b66637b0b427
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


