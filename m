Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9180D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mRS3kbAL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dx/yJr7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=; b=mRS3kbAL1G8OFZ
	IJDRVjG6u63XdH6vqoFa/9+Yy9JI+rOG8H2pfSMTjGnJIp11rSZ289uaptO+ti/cXrEA+DXxVCjWc
	u84fauYLIi56MbK2BHbPg7/eDpFzWDm8ttlkL6tIy9MEjn9RwKDqyKJHxWf+6XDB6Ilj9LHJryRO2
	xg6onAOP7YRzJa9LJbF4c7r9PdLLweQ8ahRX5YJa6Bp5PE5itt5Eg3NT4bu1Lxhnki0mx/Ur85uNj
	8o7eOqCnAQvTo5Xkbc07RbV88XoWGeQInN8MDc4KJgQx5h3qsicY+Lj8106UfGIC3B4I8W5gFHqUg
	g9g3HkHdHeeho7+BJkQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5P2-00000007WC2-2EGm;
	Mon, 14 Dec 2026 12:43:40 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5P0-00000007WAv-1Wqw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:43:39 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-5365d26ccbdso36067461cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252217; x=1797857017; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=dx/yJr7fu+GjB7/QVSUtF0aNCv6vkCdgxgG286J1Z+dQH/6EOYbBkdmptZf41TCoxC
         /ogBita7H4i5Bv5eOMH0n0xaAJfweFhWOw1wcvKpJY0dzL/66ztTwHWBPjzMRLCG5SET
         x9n5MqmAt2C96UrHkoSQ9pt5LJGes3zMMcr8nSbtUKGHHjZMG4MVN/EKIizDqU0zbi4r
         1HNdEBx/aWiS/L82Rc9mGBqciWGAVfLY5a4bccIPlhGrXYeYQnVjYgHkS5mfMsIIVpmV
         Y/4n4dyQDIK8gDnIldHT7PsnsgJ2jjNOfN4ataFX+FbdTwoUofN4AiKkw2IBAjsdYw6G
         57lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252217; x=1797857017;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=QGDioXPSiIaD0Q4yv5wyiZ8rFJ1O2Amo33H5j2WEn1RyxuH17xORe9d/vF22OlKLQT
         XcPHqb0oUzsR2rCZTx6ShQeuSFid9Ui6J65CZ938pmPRWsMp/0aHfbw7Rlbs8f5glXbh
         s+ZPyL9CaeWPdwd8XkfnJZQOzobUHHmvklY05vArmn6bZRuGk+UfbJHc9YC5T8CzNqcq
         5tfqKeQuCb3TcrhRy4/Nm9fzm4dAoYRjxZ5LpZlrZU0y5AMAtvXHYbe9VYNv/TskYNMR
         jPMl7FRkqvCCSFXie6gDIOjGXk9Y1ZhRoxHpbOlKTtEVuRY0v/qNEE1mYqPkvx1dG69/
         y26w==
X-Forwarded-Encrypted: i=1; AL+hErHHQ7xBNj4FP00juoT8ITb9AMdADyvELoWr2wBEQEdbBHo4+60dBWW09p1HrS2x2lb3MQUV/Wkossc7hzNfl6L5@lists.infradead.org
X-Gm-Message-State: APuU4Z/oKDS1Xihr3CoDlcUdUG6f3n8NQMsNz+TjNs9IpfsyDsmwd53x
	kO+psWJj9L8d0TzjgfBcEi+Eol5BkngLEHKK3w8O5de0HHZLUOl4Bqnv
X-Gm-Gg: AZFdTZeWFyEpcLQ7P3Rvy3WLGHuzQeQhSjhbwm7g8/FZQV/k8EMhS6b56xjfUn4JHXP
	PWjmdcIX+KJ3M3S6HqkfHFlzCs8GAqaNAGtwrdK9ScKUgSxUcIF0gAkEpv115IUWpwWr3MbHD7N
	sMIG5O+CN+C0FPgxLAMlWeQm5Xa136yeytgfb/qcxCZwfX9CgbVgp1p5R+6uIbhweXu57j9pwza
	YzD9HTDMAWR1Tl7tRqOUXRfko2weMXcg526BOAPq/exWbRA6jvmGCoizLOXeZmdrKdF4abGeNf2
	d2zhgwIzhybPlFLWrtBXnGMqQcEYRBTncbrY/HIWEq4c00RIR28w6VToWH8nfE6z+3pWWpt0zZj
	hr764vtSXe/SIh5dO5ixLX2yyCD/ySkoHb4lFu2+1N8taV/yfNOTx3ctU2HTX/ywWQTukvpryF6
	hEzF9ybePp/fdBBuv29jiEzdH+fbC7DNNqddBUntVA28irL3zpk1ocI7uisH/gfqul9kVaK6Gaj
	SitSdSXLy1Lz3zh+N1WM8p49BoB7VAiOJ6HMBJq8lGx5zcyxJ5l1F7XNYn8yv76C7W1J0L7qgA4
	IVH7hWjwQ2X8Q5B191C5eiUddvKWF8edp7jIBZq+F5GUYjfGseyoerCFEgPYkWsqf1KJcj6aPDC
	o4N24Aw==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr37350981cf.74.1797252216867;
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e1857sm41579151cf.1.2026.12.14.04.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 14 Dec 2026 07:43:34 -0500
Message-ID: <20261214-0315Z-a733-usb-v3-7-review@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-8-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org> <20261213013127.3204917-8-alastair@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_044338_421871_3731D3E1 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -0.9 (/)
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

On Sun, 13 Dec 2026 12:31:26 +1100, Alastair D'Silva wrote:
> Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
> the Radxa Cubie A7S.

On the Cubie A7S v1.10 schematic, U10 (SGM2576YN5G/TR, sheet 13)
switches VCC5V0_SYS to VCC5V0_USB20 for the J8 USB socket. Its
active-high EN has a 100 kOhm pull-down at R65.

USB_HOST_EN comes from PM5 (U1B ball N36, sheet 7), which matches
<&r_pio 1 5>. The existing vcc-pm-supply = <&reg_aldo1> matches RA13
tying ball 1P22 to the 3.3 V VCC-PL rail.

I built arm64 defconfig Image and DTBs with your posted v3 and its
prerequisites on next-20261209
(15908e5a31434d8e401f705a065ad534c8a6b22a). dt_binding_check passed
for both host schemas and the updated sun50i-a64 USB PHY schema.

I also ran W=2 CHECK_DTBS=y on Cubie A7A, A7S, A7Z and OrangePi 4
Pro. The pinctrl interrupt-count and UART compatible schema diagnostics
were present before USB v3. Patch 7/8 adds this DTC warning on A7S:

  Warning (property_name_chars_strict): /soc@0/phy@4100400:usb1_vbus-supply:
  Character '_' not recommended in property name

Patches 6/8 and 5/8 add the same warning on A7A and OrangePi 4 Pro.
The PHY binding and driver already use this spelling. A separate
schema-only run with IRQ-bank v5 2/3 [1] and UART binding v3 [2]
cleared the baseline schema diagnostics and left the three DTC warnings.

I did not boot or hardware-test this on Cubie A7S.
Nothing to change in 7/8 from the A7S side.

[1] https://lore.kernel.org/r/20261210152926.355111-3-pmazzini@gmail.com
[2] https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

Enzo

