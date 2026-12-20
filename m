Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46033606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+wEdnHa;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IFD5emiN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=; b=q+wEdnHa25ZjVz
	0iPTsScBRzzd62wvAKmrumXQRm8STDpZsxebLxcPFMnejzvouZ030suaPnckVrZw7X1yNeNcneYo9
	SFtENg12hdR0feOMyBUJ+6iElvhsOUe0DACt5ctf5cyuA8r8vGMPyeDGb6SAMzFb4+BLmyr3I/+LT
	lxEqJNE5XJ4rOpUBGzlrvG5q3PfcPd5uHmJYOmDYiREUnUCOjc50urSepVzl5BgCdZ3shDTD0vtiZ
	t0nKP0Fzw8TGv8csATtBVqlPESD9IjlncTmXoTTCg3Jbza8NwzHj9wQ3aCjBjCTtdQfTH7FnA1RtO
	f2cXFtgqYhVi7XWeRIJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLaQ-00000006eX9-0ock;
	Sun, 20 Dec 2026 18:24:46 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLaN-00000006eVx-0Gq3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 18:24:44 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso219658f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797791081; x=1798395881; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=IFD5emiN2smZkSJKMT0qccjUn7rs4w5SJ2wZP5k8uM4nEaLFg6skxKTp8x3E21xTXE
         9F2JwqMeX901VWlIyah1LFTrVvqY9LEM+tVCeDrCNmXIrdU8ilM/4h7eIPsscwKjYAZJ
         +synqMyvnKqa2A+gZpK90t4R8kj0K1Oaf/ahG8WKGD3rj7mC3/4zYqKvIlbtM8BnnlKn
         H/+cZrDbN/mHZy+g2HuAmjd0pvpCApJvU+6JFd1N09vnaOCAVE7OKu5n0TTXT1th9lzc
         ZOZX+3GQm3xUL4jlf6fSvX4q13qw3eSfQ5BLBqY4OUkJpY7mcx12pReIZah+2Ptuqy0A
         AmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791081; x=1798395881;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=iCfycF1/5arpjN8u0CBB+RCeKg1anIRnjnp7PXtp1S5qZTd77AuyPYunlB33qnBE2A
         YRko3sECTUAspXWenZeMJP3SjS8uQwExmqGkwkizTaxZk3NYvS3qrqgJ+LQceRl0H7cL
         7URD6mOVjkx9tpt8c3xWRlN8zpDqR6U3JruyT0wobuKzIVB94qdsFTV8w/qrc5g1yOKY
         tLUPa6Qb5ILniJ+I2TmZJMGaZwugxryPo5rMBZcwjf5BcLytowgynPdEAbFelWlEvadK
         7WaGV3BbeVeXmrgPqFlAQQ9+ipa6tKMtbQR8uJzbg4HfXAxATjeLn5YmWrIkRpYhiReU
         n82w==
X-Forwarded-Encrypted: i=1; AL+hErHOtNlwpW/zeA70EZ9HuKNtpCYCrTu+Uj5ylbDPvlWdaq+ktrrTizacQdjIDP+V5Fbqv0UuTHOXRE3LU7B0aAES@lists.infradead.org
X-Gm-Message-State: AB4q+uHOgjXpd/ydKoYRtLYe5FUzwopb7dv+q+WzVjuASDF90ebMpZAR
	nGe+W5UwqUwskQRbipxM5Ei7M/pGa0Cx+74UyvjSiwH6Cl5vLkxyONQcp8XJ364dRgMzsoRVjTh
	Un4g2
X-Gm-Gg: AZFdTZe+Uas4mi0psNQyO5s+mzwA7nzHoBqf1FelvfvK0wxxbSaUktTPxPieGxaruXx
	gXwvnBCm92PZE4PRAy4huwVZ1dfGVT8nZePzvAagQpFZHUxU1wFgK3KmQAkWVeoMi4N5/oLXooa
	KUXWO+mdMr0Qhjidnckgm1zdFm9MUbiCO+h/2j+qkl/lYATgpEGPynDKGqeuS/Igs7T4DI4Ykow
	4nvSVD63LcPOZ2f0mjuW0TqDIVEuFC9FIM2SRrlvltvGv9MZo/5qVk8war0rS2mxbGHrbgSOjRF
	K46ghbhSXFR60hoa4o6qc3JELPpWYI0QD/1RyjiYvg4vUQnJlO/0k82Nv9rgrVvunZx7QCh+BzQ
	UNvIrss8bGIq7gaGlBf/RZeDRpxs+WxoA34PlfDTEZ74HsByWq/hC0LCB6Bw0aIixKBkeztSYBo
	NUwhuZWuz+kDpPau+vqQ2QDZh79n/0weYo3k2u+BEnBlY9k1+W3NEtI741KHvGuLK0kcvkqi8aS
	U58KWSiTBtiIdbtA7i+gUquQboOlvVEXaqM3GDoYyMZWvBa9Kl/pbVkMCD9ASPS6X/FRudOnmxP
	7MpUjYgvvTyCjicDQJDK8rb5xRJAw3pJYpqHLu2hGVKCpOfdRnT98/j7ZSZFA97W7xrlZAE=
X-Received: by 2002:a05:6000:144c:b0:4ef:29b6:4e3a with SMTP id ffacd0b85a97d-4ef29b64ee6mr7089992f8f.20.1797791081137;
        Sun, 20 Dec 2026 10:24:41 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm13087778f8f.13.2026.12.20.10.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:24:40 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lucas Tanure <tanure@linux.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
Date: Sun, 20 Dec 2026 19:24:39 +0100
Message-ID: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_102443_130351_A268FA34 
X-CRM114-Status: GOOD (  33.33  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 15 Dec 2026 at 22:40, Lucas Tanure <tanure@linux.com> wrote:

> The meson-gx driver turns HS400 off on every Amlogic SoC, so eMMC
> cards stay at HS200. This series enables HS400 on the T7, following
> the T7 vendor driver, and enables it on the Khadas VIM4, whose eMMC
> (Samsung, eMMC 5.1) has its data strobe wired to the SoC.
>
>  - Patch 1 describes the eMMC reset line of the VIM4. It does not
>    depend on the rest.
>  - Patch 2 sets up the data strobe and tunes the strobe shift after
>    the switch to HS400: it reads EXT_CSD at each of the 64 shifts and
>    takes the middle of the longest working range, as mtk-sd does.
>    The good range depends on the board.
>  - Patch 3 tunes the CMD input delay, which a 200 MHz bus needs.
>  - Patch 4 runs the first clock input at 800 MHz in HS400 only, so
>    the bus reaches 200 MHz instead of 166 MHz. Other modes keep the
>    crystal, as their tuning needs a divider above one.
>  - Patch 5 enables HS400 on the VIM4. Without patch 2 the driver
>    still clears the HS400 capability, so this patch is safe to apply
>    on its own.
>
> Enhanced strobe is not used; the vendor driver does not use it either.
>
> Tested on the Khadas VIM4: sequential reads go from 146 MB/s (HS200)
> to 172 MB/s (HS400 at 166 MHz) and 184 MB/s (HS400 at 200 MHz), with
> no I/O errors, also after warm reboots. Only this board was tested;
> tests on other T7 boards are welcome.
>
> linux-next does not boot on the T7 as is: since 5b07c36129e7
> ("firmware: arm: scmi: Add centralized detection of truncated
> replies") every SCMI clock fails, and the SD and eMMC hosts then fail
> to probe. The tests above ran with that check reduced to a warning.
> This is unrelated to the series; reported here:
> https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5=
h=3DSw7zPdKdQ@mail.gmail.com/
>
> Patches 2, 3 and 4 are for the mmc tree, 1 and 5 for the Amlogic tree.

Hi Lucas,

I have measured the timings of this controller on G12B and GXL for a
while, and I am worried about the clock timing that this series uses in
HS400.

The phase fields do not behave as the documentation says. core_phase and
tx_phase are documented as quarters of the core clock period. In my
measurements, they only behave that way when the divider is a multiple
of 4. At other dividers they land somewhere less obvious, and at divider
1 they have no effect at all.

My guess is the HW counts the cycles of the input clock compared to the
post divider clock somehow.

In HS400, this series sets core phase 0 and tx phase 0. At divider 2
(patch 4, 800 MHz / 2) and at divider 3 (patch 2, 1 GHz / 3), these two
phases land on the same tick, so the controller launches the data on the
clock edge. Only the fixed tx_delay of 16 steps, about 0.8 ns, moves the
clock away from the data. On G12B at 200 MHz, real data writes fail when
the clock is delayed by less than about 500 ps, which readback
confirms. So 0.8 ns leaves about 0.3 ns of margin. The size of a delay
step changes from board to board, from 50 to 62 ps on the boards I have
tried, so this setting is likely to be unstable.

The upstream default, core 180=C2=B0 and tx 0=C2=B0, works better here. At =
divider
2 it puts the clock edge exactly half a UI from the data launch. On G12B
I saw no data-write failure with it over the full range of the delay
line, 0 to about 3 ns. At divider 3, which patch 2 uses on its own, no
pair of phase values puts the clock in the middle of the UI.

tx_delay also delays what the card sends back. On G12B at 1 GHz / 3,
core phase 0 with the clock delayed by 800 ps makes CMD13 fail, unless
the CMD input delay is tuned to compensate.

A write test is destructive, so the driver cannot really tune the write
timing at runtime.

We can't do write tunings so the setting must be correct by design.
A setting as close to the edge as what you propose here can cause
occasional write or command errors in the field.

In theory the T7 still share the same v3 IP as the G12 but it can
behave differently from what I measured, so I may be missing
something. Can you try the default phases at divider 2, without the
tx_delay override, on the VIM4? A sweep of tx_delay against core phase
would also tell us a lot. The sweep must separate data-write failures
from CMD-response failures, because tx_delay moves both.

I have a series that sets the clock timings from the divider and adds
HS400 on top.

https://github.com/jbrun3t/linux/commits/amlogic/hs400/

It still needs some work. I'm hoping to post it after the break.
It would be great if you could test it on the VIM4.

>
> Lucas Tanure (5):
>   arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
>   mmc: meson-gx: support HS400 on the T7
>   mmc: meson-gx: tune the CMD delay for HS400 on the T7
>   mmc: meson-gx: run HS400 at 200 MHz on the T7
>   arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
>
>  .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   7 +
>  drivers/mmc/host/meson-gx-mmc.c               | 173 +++++++++++++++++-
>  2 files changed, 174 insertions(+), 6 deletions(-)
>
>
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> --=20
> 2.56.1
>

--=20
Jerome

