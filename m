Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01571606A695
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cd4SMFQs;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NJIE7PSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=; b=Cd4SMFQsntKdOK
	HKoOa5jvdWna6ROn0VK1iWh2vO03XyGGk5qtuuHjCo0dGobRN76WxsyyuGblGuAk0gHEjmvTWFPhd
	m1EloD5okVkeD+/sYV2q8AqL3JrSFF2Vs3jrV1Op8kiZp8vYKYhieZLY7OUtbWnalQFSuWXXbgixN
	LiY/7CHomCVjaP+XneRokmR14Sn2B6fh08GEDzjZzyaX630VId0Y+zm+dIlvk61YHgEJZRkwkzfGO
	sGtIjxA1T/FZmiK3Knuyq7mNpWPMZXC3rJOTH+yWF06mE4KMfnrt0P/Dxvj0cyD+ddCEU0CXUjn0f
	jXCxV0N6fkoYCksS7Eig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOWX-00000003OOU-3foq;
	Tue, 29 Dec 2026 04:09:21 +0000
Received: from mail-pf1-x464.google.com ([2607:f8b0:4864:20::464])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOWV-00000003ONh-40nE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:09:21 +0000
Received: by mail-pf1-x464.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2190757b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:09:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517359; x=1799122159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=;
        b=nmU7fnCr4dT8T1LPRzjmRiC34kbQjFcd0qD7w2oNyOMPVP3J7ER6l88bzrOe6tIcil
         VeQbW/eqHAlIcXru0dxdZvh2GEDs5nUkGr7WihXI4BcEDXD9UKSVMSgCungyl954vZkS
         RqKuDa0TfhlsI1F5s/rDeSUzUclYTLMFvo2L4PT+pC/MuOh/OEtOXj8v98mPiBNyHUFt
         eDe0l4dPcETWaLyVZKB+NlGCfAAgeSPvTpP3vR7SbGo3Ta75ayiXa+NfJD8YV5iohzv4
         Fmn3VuQyoGFiOVW4F3fgAdVW4H8X/Qy9BacbbR5NAy61sPqojnah5esaeZ/Xp+TGmbmp
         oW0A==
X-Forwarded-Encrypted: i=1; AL+hErHJCNih0lXzmnCPcQZgFKcCXAf41JBp85A+HNpZx9E746//sKNjAknwbfb1VWe/NVrv+ZAE6Quk8qKO3ttWlE+j@lists.infradead.org
X-Gm-Message-State: AB4q+uGvpTNcvtnpAyLU3xY7jvkzDy7TwDlFLaMKl6MSHCrLwpzVLMka
	gil/0VwsJaaKX9zhReIol+PqCrS9J+hWngp2ciQWbUBQIydsz39VT2wI7q14DPb7nKnjM/ccpyp
	sK9nUj3khnm8CRXIC0nfW0SX4KiXegrzrtmyQl4YqlvUg6vrKxrRGbWmcl+2zjwuVlSz6aV2xf5
	9OSbn5qHtUYFY8wCgpodJIkDE36pO0G0ViCyvqVbl1gFk9X6fBHPk3lZ7WdFO0p4pWHE6+x+4CV
	zPCzR9GuCrBC2mmyIUa0JUHWH2mB8DcGmc=
X-Gm-Gg: AZFdTZe+Y4WaK1tjbdZUtbD6DM1Vsw3R8FtY1yIhfkRG0M/UHuKWFgoCjVj82dy4J4G
	27S/cLcBHJvAGbT/WkASCIDcNlCv82k2e4JmL5B4k+Sjds9ENr0ITJRFWgWlY1TvhCZfD+yDDpW
	WMuxp/WQoAvN4UmD0b8QP3RHyfGt+ywpPSNBNell9C7TUp/wqETSQ7tgfgExcx6xfVnP8lZxcmg
	9XPwvGyDW/T8n+w3OGWeCvUiUZYCOhMoLOAXEHQOpi2eNk4lIA5zdZW5JCwMm81vVDif4ql+wH3
	8v26DHayY3hBgKK67QI153yV35kKZEhTH5PzQ1PjMaqsUTDuKrdVLBMh+9ZQ47uDYyq27HP2xE5
	1R2buQsWF/kqgSJo0WdY6ehfHfhl2ADkgdAGINmB/KFBpga36BpxzPx/N1eGAKChbQ0nZ0zWsVo
	ShYckk3gyjeEn+DVaXsbcW0YaK/5dxZCDCXDrI1IGnXIwnaTyhHgzVqA==
X-Received: by 2002:a17:90b:48d0:b0:3b9:28a3:4de2 with SMTP id 98e67ed59e1d1-3bbbb31dc75mr15964405a91.23.1798517358778;
        Mon, 28 Dec 2026 20:09:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b0d4f4aasm21458973a91.4.2026.12.28.20.09.18
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:09:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso3569965a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:09:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517357; x=1799122157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0tUbwJdpwoJ9HwJzhEmyMxVgldotcSqInCPSIh30mA=;
        b=NJIE7PSFI4GJ09++Y/yDrAoLZE2r6pFGo5QpOBz0yM//I0FuFNEiFEZ09Z+547ul2E
         euJunAagus9TtZnnXByFELraLJ5v7XDBBaCq6VrXvxlixFCdup6zubMXzVfaER/bV/3a
         JWcvJL2lTdiSW6FiqJ5wg2GuokoMr8ezggwLI=
X-Forwarded-Encrypted: i=1; AL+hErGWawW0Pym2JiK1nrXaAWi615h2fPWgfUu+CG1n+YySvDmmw19flzILEZ67uCTCN2FGvJZGo3id9UiIlGGmWIcs@lists.infradead.org
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr20266250637.69.1798517356869;
        Mon, 28 Dec 2026 20:09:16 -0800 (PST)
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr20266226637.69.1798517356347;
        Mon, 28 Dec 2026 20:09:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm4583974a12.28.2026.12.28.20.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:09:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com
Subject: Re: [PATCH] arm64: dts: broadcom: rpi-5: Hog the USB VBUS pins
Date: Mon, 28 Dec 2026 20:09:14 -0800
Message-ID: <20261229040914.3481431-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
References: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200919_996418_9D21E25B 
X-CRM114-Status: GOOD (  12.33  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Mon, 21 Dec 2026 00:19:57 +0800, Cheng-Yang Chou <cheng-yang.chou@linux.dev> wrote:
> The vbus1 pins, GPIO42 and GPIO43, are used by both RP1 USB host
> controllers, but only rp1_usb0 claims them. When the dwc3 driver is
> unbound from rp1_usb0, the pins are released and every root hub port
> of rp1_usb1 reports an over-current condition. That disconnects the
> devices on those ports until rp1_usb0 is bound again.
> 
> Let the pin controller hold the pins instead, so that they stay set up
> when either controller is unbound.
> 
> Fixes: 70bab1937e39 ("arm64: dts: broadcom: Enable USB devicetree entries for Rpi5")
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian

