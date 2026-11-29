Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482D5606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxLQS7Hq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:
	Subject:Message-ID:Date:From:MIME-Version:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+chttVh/EzqAbMNB1INbsxCIBGvPN2r5dwpmZ+zebZI=; b=CxLQS7HqN7my0G2G476T/Y6iDa
	v1Sfqzhh+GqkhQsQIWiIPFf4exp5mynwfO/EDLHqih+R+mpDvvi6+Z7Ft4maHFy27VYs4zhGF77Tm
	FhTLSsMu31ZI6PAESMRfeOSIgL+5oX/dwDWp8ZMbJHuH525Hu+m7pPKp0jcN25+qFPCNDQBVY1UV1
	hqUOSpfAcwKcGwKBVeIwqFeF4ntRx58mSV37hDmuEUJmQPiHWYMdtasdtDZSWbud1+cmZ7CHZuq4k
	TAqED9wcnIqTV4SItKfq6bASWwP68N5KAHRb7cvSONLzUbcKoDpCUPoWQxrqD8L0AVgQ2dxJ/2Kpo
	lpad4D8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb42-00000001jHN-2qwc;
	Sun, 29 Nov 2026 09:19:18 +0000
Received: from mail-yw1-f180.google.com ([209.85.128.180])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb40-00000001jGg-2Rxp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:19:18 +0000
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5981c4834so15054367b3.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:19:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943955; x=1796548755;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+chttVh/EzqAbMNB1INbsxCIBGvPN2r5dwpmZ+zebZI=;
        b=GZI3J730a8X28uYauvqsITFNKII5YpFqtPBJpwfXEVoxPwuRtpf746WbCOWJNdq0EA
         B941o73oKH8EtpYK3j+0ZJwabZpiqJiV3qk0wysWU3iDflaXtHjM6vHgfIpyggY7t2PD
         ynYHucIw03EdM63qu4r/ZKpFxIjrr3T9G+SldfDbsO8GwCiTuQqyLJ+hpUUlxPeeN8Th
         DgBpoN5LfZqUdeo+utkeSkmUgvHtKJZjlJnNGS8Op7NuW6qbfbz3Xt6og8IiVtcN4tz3
         1ec1uJsOw6H5HEDLWGd3hMRWuH9Wp0FEz+G+auILdXIxdrjnO/18IPZxksKRFSkBhFUs
         BmZA==
X-Forwarded-Encrypted: i=1; AL+hErEZxSuIalcK1zR8/EvdQBoQ1QRf9kxY6Hg2d4X58Fa3YEkqMlvT92/g85EJ6WoC4FVLZ+ObrDI5Pajq3CGokqFg@lists.infradead.org
X-Gm-Message-State: APuU4Z9wLjMI3MGWr40/wtIr/NCChyzNg0FQMW7wDyqYrM3Rv6l+Husr
	dcUlVSztMxb2Z+kaK8zDTFJnDG2NQlk6RPfbHNOfiFswHs/OqCFxO7a9rnsKitzB
X-Gm-Gg: AZFdTZcqN385B5cvaU1WXrdqhA6xZqqF13LKANcOR9/fb1aUb1BWPg8RYi6qgD4HSTP
	W86ulVh8iHNg8KFxMXnQQwaZNusOfEpY/yyhflYYfAPMWPCqwcNVUtwzp5Q6yVqbDhAiBctL3/t
	hrinsiNJWx2G9RXTwzkjjAAKQOD3FPa+TDOeUFt+9FDbc6XeHpWZveZbvxNOrGicYmtmTT5h7Du
	dj+4hTG0JcBd6v21Sl30rIG4D0irSdZl9COQzdTlBo4KQpZA3/aFy9+86eaJ2hwpswX3CiXTlHi
	XhW+LOFBhBeYmhoY2MJDCdy1GlmCAJ3kp2aurQdJ+1voEFQ/fpS6p2mFzIE0350ObBpZ/zMQUww
	DPUS9ubJsMHofVF8+uAzsIPBLqX6VHQQumrZ4NdETJ4KpRGX5qroqez29ZSqCtyHfJjUhVNVHGQ
	W0+0JI+mdBUTCZtv/x5oSDJ67OnfwraWwAWUnQ5hyxzgaqZaIrrW7k0AvKyvErVAJjh+2sxKh51
	HG4cEI+npSws0igmk39EOgnxJX+wB7aEECQMMS2GLcJ7f9hQlutWOHJeBgvYdIOGBNNRStdrjN4
	rppOaM0wru47V6YuAc522K/QtJWRivx3CX0Ef4bQDlwduRMevwwSIybYh6YVUPcIEgQePWH2Xb0
	9BEUpyEbgKGmUMGv97fTJC2PIR5UOfKG6jX/OuV8ImrQS1qCUFksHqk+CsQ==
X-Received: by 2002:a05:690c:e3ce:b0:8b0:ce77:8dce with SMTP id 00721157ae682-8b520511d9bmr127527187b3.58.1795943954983;
        Sun, 29 Nov 2026 01:19:14 -0800 (PST)
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com. [209.85.128.173])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202f90casm114255667b3.28.2026.11.29.01.19.14
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:19:14 -0800 (PST)
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5981c4834so15054337b3.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:19:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEuS6qga9ByQRpS9amvSGSQ5OWK6HwpMWuJ2e6s/+QosEfEint+YYSQdexoK+q12rpJS+NWPKG6W9cvp52HXCE8@lists.infradead.org
X-Received: by 2002:a05:690c:e1cf:20b0:8b5:6873:529a with SMTP id
 00721157ae682-8b568735a4emr47206977b3.3.1795943954176; Sun, 29 Nov 2026
 01:19:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Lucas Tanure <tanure@linux.com>
Date: Sun, 29 Nov 2026 09:19:03 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
X-Gm-Features: Aa3M54pH62T4ybibLvBqugWytfnCdvdO9DgxwEyd7hvehWQo0ii_XV3kPDqIPDQ
Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
Subject: [BUG] T7 SCMI firmware: CLOCK_ATTRIBUTES reply is too short for the
 clock protocol version it reports
To: Jian Hu <jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Nick Xie <nick@khadas.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	arm-scmi@vger.kernel.org, Linux ARM <linux-arm-kernel@lists.infradead.org>, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_011916_655276_241EBAD4 
X-CRM114-Status: GOOD (  16.87  )
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: tanure@linux.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I am working on mainline Linux support for the Amlogic T7 (A311D2) on
the Khadas VIM4. The SCMI server in the T7 firmware sends a reply that
does not match the SCMI specification. Because of it, linux-next no
longer boots on these boards, and mainline will not either once that
change is merged.

The problem
-----------
The firmware reports SCMI clock protocol version 2.0 or later. From
that version (SCMI v3.1) the CLOCK_ATTRIBUTES reply has a
clock_enable_latency field at the end, so the payload is 24 bytes:
attributes (4), name (16), clock_enable_latency (4). The T7 firmware
sends only 20 bytes, without clock_enable_latency.

Linux log, one line per clock (37 clocks), with a debug change that
only warns:

  arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:002C5003
expected:24  received:20
  ...
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:014C5003
expected:24  received:20

(protocol 0x14 = clock, message 0x03 = CLOCK_ATTRIBUTES)

Effect on Linux
---------------
linux-next now checks the size of every SCMI reply ("firmware: arm_scmi:
Add centralized detection of truncated replies"). With the T7 firmware
every SCMI clock fails, so devices that use them do not probe. On the
VIM4 the SD card and eMMC hosts fail, and the board cannot mount its
root filesystem. Older kernels accepted the short reply, but they read
clock_enable_latency from past the end of it, so the value was wrong
there too.

Two other replies from the same firmware are also out of spec:
 - CLOCK_DESCRIBE_RATES: Linux needs a quirk for it
   (quirk_clock_rates_triplet_out_of_spec).
 - During SCMI initialisation Linux logs "Malformed reply -
   real_sz:8 calc_sz:4 (loop_num_ret:1)". I have not checked which
   command this is.

Firmware on my board
--------------------
  BL2   : Built 11:37:41, Apr 12 2024, t7 projects/t7 g6adeddf
  BL2E  : Built 11:23:05, Apr 17 2024, t7 projects/amlogic-dev g31eecf9
  BL2X  : Built 11:37:21, Apr 25 2024, t7 projects/amlogic-dev g767c913
  BL31  : v1.3.2(release):2dd964006, Built 16:38:51, Feb 1 2026,
          t7 amlogic-dev-1.3 g2dd964006
  BL32  : ATOS-V3.8.0-ec8c40b03, 11 May 2024
  U-Boot: 2019.01 (Aug 02 2026), Khadas VIMs mainline build
  SCMI transport: SMC

This BL31 is the newest one Khadas has published: khadas/u-boot branch
khadas-vims-v2019.01-mainline, commit a7b06ca0498f ("bl31: bl31_1.3:
bin: update to version 3539ff675", 6 Mar 2026), which contains Amlogic
BL31 commit 2dd964006 (16 Jan 2026).

Questions
---------
1. Can the SCMI server send the full 24-byte CLOCK_ATTRIBUTES reply
   (clock_enable_latency may be 0), or report clock protocol version
   1.0 if version 2.0 is not fully supported?
2. Which other SoCs use the same SCMI server code (S4, A4, others)? They
   may have the same problem.
3. Khadas: if Amlogic fixes this, can you release an updated firmware
   (bootloader) for the VIM4?

Boards that keep the current firmware will probably still need a
workaround in Linux, so a firmware fix alone does not solve this. But a
fixed firmware would help everyone who uses mainline on these boards.
I have copied Cristian Marussi, who works on the Linux SCMI code and
wrote the new size check, so that the firmware side and the Linux side
can be agreed together.

Thank you,
Lucas Tanure

