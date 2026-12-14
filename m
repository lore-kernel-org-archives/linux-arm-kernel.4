Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DBC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQ76fBG7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sf4Niy6L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=; b=dQ76fBG7gGwHKQ
	6ZWvGZiPJiTU3Jgr7rhJDxnr9AC97R3JPcEn7N6pqjAKDebbBmjoSn/TOesdIw3afwDfZ138NiRT+
	o7k+umzW13jUTPblIhqd9ZiO/EF84+LBY9Ls7Hp0JoqQyjv/DPEfNKB1VJwzqbchsIP/pwPOYk1NN
	om+puUjbH9E29Me876K8GmMvASP2aqxxTWk9+RiSI8UaQFmjILIUY6Z1NbBNt+wCkgPj9+VLj4+GA
	eaEFJ83NaiyLTF67krtH10OP0v38YJK2Rk4lSPGVu5jepukRhmhi6JX46gu0X1FXxmGvIlDMXPtlv
	zogBwhAv6SSucFSqP9+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3AP-000000075Zz-2re4;
	Mon, 14 Dec 2026 10:20:25 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3AN-000000075ZH-1E94
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:20:24 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso1830371e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243621; x=1797848421; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=;
        b=Sf4Niy6Lx0kjfOibLQdC0MmaT2MbbztkDN3+/ntSLzm0Noj9aCJPNFDA5x5DP6JM7w
         M1flita+KqjUfYXKoXBQJmkYg5mwyrc5gND99S39YoXrUlE0zvO7nBSwrhOisM2tybQn
         CL4i+qXPWD/XPRzE3Qd/Fk7bi9nuQKwgStGVb3FR3lY313JiFQtBhT2ln4mWCt8yYF1A
         Ellk8hpzsf68wKpW9/P+MxcUd+51aMFXJzRiGAudLkexHERGyDdS36J6uIE1gpaOyevo
         CdU5EDQJQagNIpOuyed66w0qepabpAOhCrAfqoQXfxsPJUyprMbbuHT6OEwWRzb2DHsh
         khEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243621; x=1797848421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=;
        b=ZlGCR2fhcOjJG/cKjNm/rjJn6Gl8JYY1NqPra2IK5fhZ/Dk6ZYHtxdPLpf7PYiVOt8
         4ekYXYEX8iUhPCuhbODzV78lkchLX8/nlNEVwMkOtbeYGH/KrCj5aRu9n+ZVQoo2ovQ+
         kpH6JDjhwLsYbxbJJu1tu/DXNM19SDJAvxyKkgtsnZlfS/Vv7iBBgzpJNx158Z1xCvXR
         ZjNed+0IJTpJACRtUufh17H2DPH5zq+Zr6FbKoogJsjyJy3Xgt+XJ7PC5R1CUOAKEtR7
         CZu6Ewfd50TsPl0U62xKDn2hd8a9M8VdTLAuGtyQ6czKakje6UFrwynjG5/cK3ZjtOi+
         I+5Q==
X-Forwarded-Encrypted: i=1; AL+hErEYsXVZzAVtIHO3bl+rId+vkuDrZJZ+EvsNugisqLR+PnkWxU2+lvigdvINeAkq4O+aZsD34g7COr7MdBG8b3nZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEZHGuoWA1YB7y25+BEuyixf/WQS2Pgjyy5ovW1MtNZRtpEc/X+
	H5XGHhPm6LKPfszwogYwiBWv/eaQ4fFYSL/kL0lEsJX3JxyZsbwvUlJn
X-Gm-Gg: AZFdTZeaFP2ktvG3NRHWey1QaB/n3L6haJ5HeI7O8j8br+WUR3qt40yVt1EG6Y0ZQuJ
	8UGEaG+/6mZy14wwJ4GHc1Ev04r809l+Ug9zCA1quPbsuTeP7neo/vQ/OM7HopTTyM0r4e0KZ95
	WUqDEPLRFE7iRE+QrUbHDecHoTEAo1Xt5oQk1xpubqeLg1m3wVA6x1alada0j7Jq3GOX8jTZeYq
	Z4HttTfO6BWu5FM1S93mBhWp4H2bx/cNFWc9PJ/wSlSGYI04IHBOpR9s2kRh7zFBVZGgQJscBKj
	4A8MUwbuLMqklU/ZNGNc0M7WHTUlzOZ8E/QE4CbD74tn69NjUIl3dEYBnkQayXXbZxERDTl0QTD
	qXeABnwAOC5CKPGwClrqeNnUc9GbHyEUufvdC0q7w9TWQo03RoEubBo1zOtv5Pyy5WtYh022FYF
	2SWaSh0l7R8EU5b7urw4GHg2OaiiNznGt+0KuyO/79454YjjnNoJYx1LQCXnzbljCz22osYw6Db
	o4v14Db7fX1ZCsL2z8xNEW50D/TSgkZyqw1kG2TssimQqZhyJ5rSRekeFGgzk1MjGVY+iBwLaM7
	ByPsylo4hvzjkbk3kNOXTl/3sRlsEi/S5QzY1OorkQc=
X-Received: by 2002:a05:6512:1251:b0:5c3:90e1:12c4 with SMTP id 2adb3069b0e04-5c51897cf56mr1326437e87.50.1797243620589;
        Mon, 14 Dec 2026 02:20:20 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff13b8sm1197314e87.67.2026.12.14.02.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:20:20 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Mon, 14 Dec 2026 12:20:17 +0200
Message-ID: <20261214102017.132957-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_022023_341715_51E07B67 
X-CRM114-Status: GOOD (  13.50  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On Wed, 9 Dec 2026 15:36:20 +0000, Peter Robinson wrote:
> This series cleans this up to make adding the other devices more
> straight forward as it doesn't require overridding various settings.

Stefan asked me for initial mainline support for the Compute Module 5
[1], and I've built it on top of this series: a module dtsi that
includes bcm2712-rpi.dtsi, plus one carrier board file. With your
common dtsi the CM5 part stays small.

I tested it with next-20261211 on a CM5 (D0, 4 GB, eMMC) in a Waveshare
CM5-Nano-B carrier. It boots from the eMMC (8-bit DDR52), and PCIe, RP1
and Ethernet work: the link comes up and eth0 gets the firmware MAC
through the ethernet0 alias.

Two things I ran into:

- Patch 1 doesn't apply to next-20261211 because of d986569ba4df
  ("arm64: dts: broadcom: bcm2712: Add reboot modes to firmware node").
  I moved the mode-normal and mode-tryboot properties into
  bcm2712-rpi.dtsi. After that the D0 5B dtb is unchanged, and the C1
  one only gains the AON line names from patch 5.

- The stock firmware (bootloader 2025/11/27) didn't start the kernel
  with my CM5 dtb until I set os_check=0 in config.txt. I haven't
  checked whether the 5B and 500 dtbs are affected too.

I'll post the CM5 patches on top of your v2 once it's out, unless you'd
rather carry them in this series.

[1] https://lore.kernel.org/r/dc374caa-d62a-48f8-9ed8-2804965ff7e0@gmx.net

Best regards,
Artem

