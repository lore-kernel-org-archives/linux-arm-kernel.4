Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D90E606A689
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c11TC58h;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rf7Pzeg3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=; b=c11TC58hVnIfsL
	zDbLkX7uIHy/Rdya4nossJw/DE27cseWmnGXJ12dSh1YUo2+MyuX91QcK50yVdIcP4g+mI5+oQGl/
	Nkh2K4O5Wn1+wANJHvlaamO++JWjphjfx/A4tgtD1jGQwYooifJh5TDv8jJKGyK3HKpRl9qiYEY/6
	qzmD/XP/hHnDBM/PabSqVLmmfHe9htRDxhSzh+J+opMFGeMHSpBPumPeCRjI4r3eifRRtH8hdA8Gc
	+OI4sGSZOCWBcDm77bWO8TAHLtuiMn+JB9kSVYlh7yvCLBlLLDmW2RinneookoorrjIJle71fhVZH
	Ftki83bG7UJwOTjugrqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXPv-00000002SO0-1fms;
	Fri, 18 Dec 2026 12:50:35 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXPj-00000002SMS-3Dy4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:50:25 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1107164a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 04:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797598222; x=1798203022; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=Rf7Pzeg35cc3mTzdJrJvmJI/XGtfFgPwNCZ8Bd/J3+xsKNWKXvyVlhXbATj0mOfqgW
         s8Vh/WP5Bojz7gqorN7Fp/08I71vF/rcpKsJe0sk/dJ2AgrcztDnMVDuaMzTdCcaBWck
         57B3exyoalrNawTtHd/scEX/b1v0yemqX28LWpKogR8Ofo8s0QcGBh1f+8IaxBLp6BDP
         Vy9VDMQ53FUWlidiyaNnbQQ07+KiVlt11Poh7UMBRmHWa8IUPIIhrG72SwGR8VuUtmTQ
         vQg+3n4SXeeg7lkGzS5SxZQxSxnePsk1lzxbrGTPJWlsBoTBei4X8L1wkLZ6auZSaiT0
         KUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598222; x=1798203022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwy9fF6C+QU+Qf/B94vC2DwCwkL0gcMMqTYDk0iXBpk=;
        b=KjlRXyBAP9wWgJPsm3+mu/k1ctWKKsYq+vAhHOz1zPgwvXeFR+vGYeBwAas2tsPjFy
         DqnFIr5VKgFntdrCMIVM22+8OBQVAQ5P4EfSt1iyihM2KP951ByyFFlCoMZJ2aBhySP0
         hjieP6djgz94/nquD4eS6sR8/y3cO4tiZpbHgLy2skYa23GS4DU3E7tBr3DCKudbM80L
         UfI+mUG8ayFDyLYrox+HFFIK2gMIxNyYUlWnvj6fB3S5JPyyeeKPLCY3vnfZvpEuzTOL
         6Ggw2IXKpqme7mFBHjuP6A0SkWCC7XCKb44rVX+imQwIpCZOzMopjEXaH2fEBmR9rfXO
         Rh4Q==
X-Forwarded-Encrypted: i=1; AL+hErF0WT14ygcXPemR1qm+/qSmCd6uNrhS6NP488fMN/3FXtsY9gblCge6w/Xxwx9e9+IXiPcDKbFyWNmJZevm6pGX@lists.infradead.org
X-Gm-Message-State: AB4q+uHahH7LD5g3NuFR4eNGztJdDt4rzx1vwdaP8wdlM2LE0GH064MO
	rewmWCeoTfhpBxwFbRTwv/7iQUg0gr5GCI7M66kkpZQkn2f9L9JDplwYQsQ5aVbYfw==
X-Gm-Gg: AZFdTZeOV6GTzYMRl1IetaX+aHHlohkzAUejB3Mb8OTw1m2ADIb5A0UPmtsrHwTResK
	ZXGTveds71W9R7NwlhS3V54HDQm45gAK+utY4SybL0XG/NltTDiBH7Y8wvNOT2K5l+Dp/4btWLU
	pgmelq6elhJF31RaogCvm8DTNxRoOmaWRYsR186rFyh9ljJgnrhc56xQ1vj6wKXvp1qsv3EnehJ
	317YT1QkKj4lHJkTEOODxgWiUwlpg0OT1aMrKyt83c9Mh2bHCkJv3COlU+cIcZYzZtTH8WN3dPN
	/D5xSo7/YVOyxQXNCjbD5yOOBNGjodzgPSWpU4RTyUQZ7MxTkrYnmwqEJVQK4ZK7RcXXPxhCNp5
	+w3CN/xbr8+PE+h3UY0U5LXwP4/wOEWFVUtuVTG+S5A2lKZ/AwIfGwShycIckB9G/GmmgLP5vdt
	3TD1sb2uKuP+HlmmW+H4sM+wQA7oDRdCOz4oyI9/RwoaGJtxarPZmKWl1716Cv+HUSDjl5SOyoF
	2PPKv+IFzaVqiBBGVSYpRqw0zgNSUV8PhxxdbYA5cbNKfulcVUtzmiiIj4Txr1ocj5iyJc5Do7a
	FlzNWYi6l7pr1KNqMLbr+ciKZZCIWfwTRhdksLHiPquY9GA9BreiEFe/JJR+CObR+hH9n2QUupX
	wHxuYVKawaXF56ASL2vOb/h29qoKqBuZ3L02FkCpf
X-Received: by 2002:a17:90b:254d:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3b98f476e00mr1880366a91.0.1797598222146;
        Fri, 18 Dec 2026 04:50:22 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm10998290b3a.30.2026.12.18.04.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] gpio: shared-proxy: make the module built-in if building the onboard USB hub
Date: Fri, 18 Dec 2026 19:50:17 +0700
Message-ID: <20261218125017.1683808-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
References: <20261218-gpio-shared-proxy-kconfig-usb-onboard-v2-1-f0ded4d5c1dd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_045023_856417_BC8B2ADC 
X-CRM114-Status: UNSURE (   9.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:11:12 +0100, Bartosz Golaszewski wrote:
> Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Hi Bart,

This deals with the problem when USB_ONBOARD_DEV=y. It doesn't change
what happens when USB_ONBOARD_DEV=m. I tested that configuration on a
BeagleY-AI and it turns out that it boots fine. This is because udev
loads modules in sysfs path order, and on this board the sysfs path of
the gpio-shared-proxy device comes before that of the onboard_usb_dev
device.

James

