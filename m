Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E81606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXrk8kxt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmrLXJDO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=; b=GXrk8kxtWjCy5a
	ny7F9LXpIVi7s53lBCBIzEUfgnZX9PNvuQA/HBqbj6rnrz3OjusHI5wFJ4AmI9VWHh25OxIk0HifV
	s3KvP6iDb8g6bwvX8AMW773P7Ll1/uOibZZu9NRJzjaR9XyuDRgEh03HCRTeNWabHoWCCcLeRGk4M
	rTDyAzpkrlptH8YIDO2GDhdbab1t1m0S10YWxz4LZYlg+OgGMVCnBi0h5f9GVXNxHkaI2mtZ2gjNg
	AjFAMgDrq9R3lBU4uyy/oW/5ypRFHZtyzv8ycFFvX3TA2MJwbdoIZHMrvFjNOdOpsUYONNhxOX0NR
	2z+X+hbcCe1A8FuCBgOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Om-00000007W5o-1RXq;
	Mon, 14 Dec 2026 12:43:24 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Oj-00000007W5B-2fA2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:43:23 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-94c649bfee7so80495585a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252200; x=1797857000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=tmrLXJDOv8OyKqo5xiZOalAN7MHQ5fzFxv8ijMUV2mjwZcZ/96SeJK4Ovdf67+HWVh
         xV0a2951RjIm/wX5/VvkQg/JZ6yv6QFXZwA7B4hSpkNqcvjzuI0m7zKsgmSz6zupRbPA
         bOi3BS3k3vL7aGY+MpIhQsEoTS1ePhRs1cgmx3/FKkWYihtnlyOGmmmwV7yXeRnhJBw6
         i80MIYNWi112ywYZU5291D8Anz3Qvjok21s0318Bby5efMIHJTqr/NrnvJW3ETAFP4Sn
         NO15wIE/VtKzNoPLXEJVe0YxHoiQ8pme6lNDujEKL8mosJ8SFbyeYC+AweljPin4qKb7
         fGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252200; x=1797857000;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4usPHy7TghHbYVqKazM9Xox5NfvMGO4Hu3JnDmGawS4=;
        b=BE/oPW2DRVNUZLAPYPDllYnkpjqSTZadeaMnju8VFi/THe70NAZp5vvIZxIX1TGVYX
         eV8JVjYAUgTO1AELqemSFOdhY3cuSLgq3QPR4VTMozxmeKhw30UZpl9W9bs8nRAJyvWW
         dvzi4GqGVFG1HatsfTS4oKYrus6NltXenlCBMZuj5DnezOwgTVq3eGOHnwCl8tRp7Kn7
         nuaShjvrbxfYx6sSWonv1jB0kmfIJBqfbFRdYXoZMtj/ptKhRY8hTb4kH3VDvDD6TdSb
         o0dBPkav/RhvOdG8nKDanoLG3EMkD4fneQ1futekYYeam3CUGT1TwQbifqHLQQwFNnzw
         6Lmg==
X-Forwarded-Encrypted: i=1; AL+hErGHljIu5rYkanowYxFxFjCwgOjLF9aMYoCf0yHd8G/bsnbn+POb7v7+e5Iy0fO+HeDrk6mhS3oK1i8M9fCw6o8j@lists.infradead.org
X-Gm-Message-State: APuU4Z+jd1chglXtastKyBpx4Ok0FX4gEM5LC0WOXwwNpyx4euNDV2am
	72DYWF900dv86y3fM5i6Aaj5E1JT+3A0qSEbW9VorpaSxjmW1PPQDO4L
X-Gm-Gg: AZFdTZcFco1PVZ7LfsUXjwklWc7cF2XjQj9iKxmI4rc4dwoQz6kg9HWQOPcZkMyuU9p
	7PB29B3gUM17AiSPq4oJpfjhWuf6POpZu1F5oErgCSj2xprw/pN2StN2mHWr7bHoA81E+Y+tn6x
	T49sAci57PWYpMtFdjEfeOpO/0nfCoC4llKqkFp2eh1VoBV9BCdpxEgcnsncd5HLpU5fPennDpC
	QYwINfgrtY2MUB8PSLWusgQBR4U+LVS7gABFrQQhi4ZYt9IjcRzRl3MRXMIDJovSzCk0WtW3Aqn
	f2T1768/zCoeBRtbmJrIufBVX12JS+MI1VsOOcIQbPMM3u2GtiJfdHw7QzAgI5FjwI3xEKLnmWJ
	JIAnDKb6t0vjlFklEZ/iBgIW9DGXpCEK0KpIHBI+qE17hVKOL9grJ/e5aXoBv27TVXoKQWkajS/
	UgCxnmHgAiqHntO8WioaxYToVCF4biDzplc7+qmwazmsgVdn/qUD5UGB54UORYD9Cz0c6VnTAyg
	mX7exMQFGlTSkLI+tLZz6fwRKJfR9fpvpnmhXkaPWaK/MDhObNjCeyI03mDsx7uXUs6Ifl2ZhS8
	/kjTZOZ1zqWKDiL+4VDuZV7kkKcWOJBMMHZIvFM5P+6cvdRRgVwfYzWbJitN2uMPCTHs32bSyUc
	Ynuo4yg==
X-Received: by 2002:a05:620a:4406:b0:94c:92aa:f9c6 with SMTP id af79cd13be357-94c92aafefemr628043885a.52.1797252199940;
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0828sm386826885a.30.2026.12.14.04.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:19 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Mon, 14 Dec 2026 07:43:16 -0500
Message-ID: <20261214-0315Z-a733-dt-v7-alastair-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <e8a78cd578d1a1bd7dd8d485a8e427ac8919b88f.camel@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_044321_684393_0727D60C 
X-CRM114-Status: GOOD (  10.98  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-12 at 10:53 +1100, Alastair D'Silva wrote:
> If you post a v8 of this series, could you please also add
> `r_i2c2_pl_pins`
> here? OrangePi 4 Pro uses R-I2C2 on PL10/PL11 for its HYM8563 RTC:
> [...]

Hi Alastair,

PL10 and PL11 are S-TWI2-SCK and S-TWI2-SDA at mux 3, respectively,
according to the A733 User Manual V1.00, Table 18-38 and PL_CFG1.
I checked the manual only and have not tested the group on hardware.

There won't be a v8 because Chen-Yu applied v7 to sunxi/dt-for-7.5
and included it in the sunxi-dt-for-7.5-2 pull request [1].

I saw your OrangePi v4 follow-up about moving the board-local group.
In your next OrangePi revision on top of sunxi/dt-for-7.5, could you
move r_i2c2_pl_pins into sun60i-a733.dtsi with /omit-if-no-ref/, next
to r_i2c1_pl_pins, and drop the board-local definition in the same
revision?

> Tested-by: Alastair D'Silva <alastair@d-silva.org>
> # OrangePi 4 Pro V1.3.2

Thanks for testing. Your V1.3.2 Tested-by arrived after Chen-Yu had
applied the commits.

[1] https://lore.kernel.org/r/ax5oW1ggS9xOpUb0@home.wens.tw

Enzo

