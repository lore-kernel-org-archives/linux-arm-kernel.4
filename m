Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5905606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xxdcgBKe;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OrWvEEQg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=; b=xxdcgBKeYz6Oc4
	RSNTC/jcL3Ocq2U80w7GpUAG2PfYGvC9v4k2TJv9Zeqv/TIe05UaLgmb1lOnmN2sHlQnlOKYDSOKU
	I/vzHoCpjdC1Ab+lFk8nnUiMI8JlJJ/c14gfFEL/ci1xmCNDWYxCgrRyim/Tvil7U/3DZeoCzxNvL
	VC8s4/T8BJdBZztlsmBavr8F5OaaHc4U37Kf9veaLla+HgvX8UzhXmvSZCMw9CDXkiM1ubVxojcYf
	VeAdD1fQ+r9zxmMGyoiDFr0xaiTu4ZclE6HhPpvliN5uLh3Kbd8amxjzlt/A8ApDIsYDtc2JQERc2
	w6tmVX2sklqGYCCCmXYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadE7-00000006qg6-24L0;
	Mon, 07 Dec 2026 18:14:15 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadE4-00000006qf8-1VUE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:14:14 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1969287a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:14:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667251; x=1797272051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=Lqtp94oa2HGGv1J7lrDWkA927KVz+cSqwwqsjNjTa4ysEOljnp2Jv7QIdaXxF19tYz
         UuC2EXZ7+ufe5WWaoz3VlhgETlOrhpKsc5rGPeo/wSPfQj0hAu8g21AZrJ9XyTOSFycS
         Tfi1Ua8J60aAvYGPqxmiXgEPrZQ59IsxNzu735qPZ9XQPDMLT5+iN+W2dYEktmSIm6IZ
         znHh8GP60gtFApOzK657YMvBRvrwmQXu62okhvXujUXnEDSiVEhoRknMOhAMcXqnsp7G
         KJs90k1fAP1HIvwkipkWtGWGHEAysPamTB+983qBqw4iyJVgmcvSuGnKHJfI6RrSxtzG
         I9wA==
X-Forwarded-Encrypted: i=1; AL+hErGQahfb6Tp0M7SNvPay7vFSrd6BadgnGe3p44iXA7GTNtxdt3yxlBO4Id/vNkToPTUtvfJGVIOm2HaV4QyPGNhg@lists.infradead.org
X-Gm-Message-State: AB4q+uEb6d2/JGZYz+AB4zTW8c5C3q7dVumicRdrJAqO9aY4tZFFntEg
	8cYaAZmWNb/HVlpCOzlx/6kjo2Hbmw6VnRbpIBam0tUil8Rk3urZxGNTaWtLLsQt+gjMd1vyS3t
	BvVEZUmDvluWDZYl3lOpcvD32jsbrl5mIwDiZ+Ht+O4+jyutL0IOQ6B1jHi95JgmkFxqIyGKFBc
	evn1GRNdxYelP1sWHIl++pEqioudreNUvLUoQPdsyuNUszZHl9asc5F8JWI8QkkhbZfeioCO5uT
	LEWDMhv4EKOI6Dk42f9QL14WZ1rNvwXy4E=
X-Gm-Gg: AZFdTZdNWK3++QPP5Z+S5jKtEJZwQwoGb69BP5FXUxLqfZcy6JcCzURp+2J9eWRCJdy
	Dmsi7qeiglMpZO4KhT3bky+T500nEh+T0UAR9/Y7wSmS4qESgSlRhcuAbAD98Zb0Z3yEjDuRAS0
	FEHV1TfbyKaBTYiLUTHFUrrMHiDdf67eDCSfTHM/3r/KQBxkT1mziQw95UzrM14tk7mnjWaY7bu
	xpjWzmEo+Fs/zX4iLivhMnzIlY63+QWuyGQqdExyPrDRZpxgvhS8dEoFtR8F3tMJMJJmjESz83J
	jIiIal6AI6lkSmEkINa4HzhGpHKSoco78BdnoBqDI1exjOB6WOmrrWq24To0abchCiPs0OveJ7D
	girCPStFSOV5G/U0sPgzI7NvazBu94rTWKcY2GNlHGta/EPY48Cq4V3wXq18D+dzZ9yEfAvKYkZ
	X2Fe3AFmLzvE6oU5qaruq4gHcQklJABvKijbLtpUg5
X-Received: by 2002:a17:90b:28d0:b0:3a5:147a:3b63 with SMTP id 98e67ed59e1d1-3b5e0549095mr9617269a91.8.1796667251247;
        Mon, 07 Dec 2026 10:14:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd58195sm146680a91.7.2026.12.07.10.14.10
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4535489a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667249; x=1797272049; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=OrWvEEQgNH+L2D+LBSKqv+46wMOS0dd+HTsKUPWh4WTUJhho2hUFxdc+cDnFMW2C1P
         bfZFcicn1cp5R2If/YheNzA/dcPlUrJqVM6wk0YZgilg+6iwAzoyEaY4gfBc0iltmcX4
         asHA4mse++E6JLuAi6RS7auYtFLiCIGPiq79g=
X-Forwarded-Encrypted: i=1; AL+hErENeyLHfIV9hL6IZlsOGivhgeRMGk5HgAlsiYOkyMHa6TJenGBzMIOr/QKkD7tW1n2DYzrgVu+bvvdnk1lReLCP@lists.infradead.org
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001146a91.2.1796667249158;
        Mon, 07 Dec 2026 10:14:09 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001114a91.2.1796667248661;
        Mon, 07 Dec 2026 10:14:08 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm314111a91.17.2026.12.07.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:07 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
Date: Mon,  7 Dec 2026 10:14:05 -0800
Message-ID: <20261207181405.768090-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101412_402803_51D4818A 
X-CRM114-Status: GOOD (  10.63  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:51 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
> tag enum.
> 
> Recent Raspberry Pi firmware exposes a structured mailbox property
> that returns PMIC ADC readings (voltages, currents and temperatures)
> in binary form[1]. This is required by the upcoming hwmon driver for the
> DA9091 PMIC on Raspberry Pi 5.
> 
> [1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian

