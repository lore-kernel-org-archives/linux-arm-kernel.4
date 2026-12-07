Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3B2606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7d7Am3w;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UXp9qvL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=; b=g7d7Am3w1e4rba
	+Wy7oO8MawnYLsjZ5beHk9lBqbN9GldzdYPwi27R75EEDIDErFM7wog6MhOMokUde6q9Qraer8Xv/
	gLuJmJS093oSnh89DCukKigtYNlLVYYesmTI6xLOjXW31R+cTPmFEsQouTZbRf+JLohVlh7eMLrer
	SzFXRJ4ZOeMbqjRgcbeVtolDe2BbN8kjR+Sb26Lrpy47TlORlElIMTtLkedHVfkPvZUa64DBaQ2IP
	WeNz04DoQqMwI68JAEysrOHIDypaKL6w5MG7/RKnqWo1e3e5ce8wQrY3TJxahsMYpkRznH41xxZ/B
	st8pbxfPyIvVfyZdoQ3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadFG-00000006qud-3GiL;
	Mon, 07 Dec 2026 18:15:26 +0000
Received: from mail-dy1-x1361.google.com ([2607:f8b0:4864:20::1361])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadFA-00000006qtC-2R6k
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:15:22 +0000
Received: by mail-dy1-x1361.google.com with SMTP id 5a478bee46e88-387504e1934so3937962eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:15:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667320; x=1797272120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=ccJ3JLdE7L2SE8yz8BMl784t39SBkDL0XCiJcXlHTDczG4LghlleFYIsyiwtdMDSuN
         LfPx1D4clhJl9N+rq7/NdeRBITolVV5PMyZ/z8hBihApoyN73BgnNP9XDB22HQsUI/H4
         f3EKEKpw2avDoQ9R2n6J91Bf+PpTnF869NJfY32ev/PXrJON865okWoxPocYm+lMj6Iw
         FTPdf1akLntRkmoTloySvnBlHWKO42R44zF3YPBpI70Dh/vLcUywGExX2LIJFY6eWpBM
         t/yeTLgsJtXsKDN4VPf6wEOk0fivJsX/o62RxoQ8bM3Rg4KKZPUUceekau13dcJ66Ioe
         nvzg==
X-Forwarded-Encrypted: i=1; AL+hErHa+JrtYY4iIgLgI/n5YjjvYC74LEEkCTR9MO6DOetDAi2GgF+Z4sRXsCfkTk/wpFV8ckBFETAGPMwq0pXaU5ym@lists.infradead.org
X-Gm-Message-State: AB4q+uFgcyP21sy74g+rBjYFsr44ryVQqAFuf/FandrmZDHU+OTCjDc8
	lXRZAWPpGaa3GMSRU6iczK8boMff3AZmMVc+F3ZtsCiA+uPU2PFPwDeJxn4TaFmK+KgCybAPowk
	FJwl2hKI/bFBxhGnMRI1ygaVE8DltVVlrRV+AI4T49glghcBOLF4+Pcgt/Pp6AArJAy+JNzpJs6
	QAddddTqgpGCZrtiZQjimAsBbrZndhaEO3FRKr4fQyeNUVzna1kQrZujd76T601PkBD/wuFZfZE
	GhYuxM8afc4xjzYNr0EcWMlPfs9ZRZQAXo=
X-Gm-Gg: AZFdTZewVknLs8JBvHliVCplo81aMQWjTeqwP7yfMuDrFdy1QfaWmlzxLkJEdILcp3M
	maYF4swPBkDspeoqGB4KrTa4v/kjeIXXPwpxKQPR19BduuSQsqx+JedC3fgwBWPQkhjAif7RnCc
	f2A/23ikU+Bx5t2zJoxxCK5aVJOMsmulNN69h/AG5Bop+XmagOmV5Nm+Ip971CwhT7f0EkWBc0B
	U+/bG7zOSCKko9gn1HZOjPc+GJ7h74s+gl4nrvhbnfdnRY/T4P/5aMV22NLpY/Y3y5Xy8acv065
	PyRMzNAjNxNvekw6ms5Wgiqv33ywMxcfdGIx85QrFAiyohc/Li0UZWqivClqGGEXuUxQxJca4Zo
	7HaJH1vjvTol4f64AkmztwQSA9Ktmbck3LOC6D1E6nGGSvGVQVtauEmD30mY7d218sljEW5A0Bp
	HAjhFA1P/GiKZOJLiK1F+Ifj/mmeglOgNbo7cXlgnouns=
X-Received: by 2002:a05:7301:fd05:b0:386:ac97:f661 with SMTP id 5a478bee46e88-3875212b862mr10988772eec.9.1796667319165;
        Mon, 07 Dec 2026 10:15:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521738b4sm1846578eec.5.2026.12.07.10.15.18
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:15:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so3121361a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667317; x=1797272117; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUA7DsNFDVN8P+GpfatsfsHpYULcCMwspwAkrhlSU1M=;
        b=UXp9qvL+VkwNwA0KucA1cGI5u8GTrJ3IUPbAEIaIwz6xlDEMhRnlYl+YvxC1Hd+edY
         Q74npKvOaQpzIlTsxdL8siCRvAvK/yrCJk1wF7TBW6NZ0485kcn9HjX09vXpGdeBHOD4
         BDyQBUAvzEXs5X+XeT7XrtyHSV+irI1W9lpj0=
X-Forwarded-Encrypted: i=1; AL+hErHhJ0Ez78y3zGXJKfMXQrArvVXF2PjL7aj7SDb6cT0byvLrxAzyMkghNHa2LgiDS0tSwqJ9X0gZE2XVCdrvLQUS@lists.infradead.org
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996404a91.0.1796667317125;
        Mon, 07 Dec 2026 10:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4b86:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b5e047c31emr10996358a91.0.1796667316454;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm320267a91.16.2026.12.07.10.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:15 -0800 (PST)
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
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Date: Mon,  7 Dec 2026 10:15:14 -0800
Message-ID: <20261207181514.768432-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101520_649139_E8DE5CD8 
X-CRM114-Status: GOOD (  13.26  )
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

On Tue, 01 Dec 2026 20:40:53 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian

