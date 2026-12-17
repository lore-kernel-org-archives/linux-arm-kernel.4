Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C57606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+7Ted00;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X7pPu6Cr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=; b=S+7Ted00OFv2flN1oKDqR31c42
	PGgbaTevnLUvM+bs/wpN2o0jDNMDhjHnbvcWAcmVO5isMWF2gp89g0CxKpLA+SnuC94UC9fgQHaMA
	A57X/vpUCdnxTv7j2mSWIb+nB91xstJjRSpzDK1y57bQLJGPrlAR99ZV5vkp5Da4uIlGiAoxs6mF5
	S2OYJUojU30vLrDZ/1Om0hlMVmIFYlIq//Fhp6VzjS0vb6Kc4HaUFoBmone2AbtwDDocHC6yMQ0rl
	OR9Nrot2Qer3MpLeP5DoBTdNjvPEF6xeLydVd7XkSe/3s8fyoYXYuiRoLBMfZWnnRJdfzzJQ1ZrBI
	F4TVQLQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEcI-0000000HQ1Q-16IB;
	Thu, 17 Dec 2026 16:46:07 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEcE-0000000HQ0n-2Kg5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:46:04 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f02f04a426so7270965ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797525961; x=1798130761; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=X7pPu6CrlKsP53dFOYxPwjWhMfIknyZ2axMawuC7jNwLJx+cQiyrdSJZudSJBarTqi
         WnRcekn1lCbBF9ngWtIFP3yKokOolb1sy/1tRQlttCx0o6VZOoH1Xvvpk6sT9e4Ou+56
         6hzT8aeJ8dfrSSbZyt5Gt3B+pzfIBnosMHALf07v3WEi++7ruSi8rqo3W+819WxfGwOd
         op7WCQEHWf930luffPIi6YDptbkoEqj82FLms7ks6xGJYJwpjX8QEnlaq0vTznVFcXpD
         7Fycf4dhiQhT8h0WgXco+Vs4FlAVaoJWkdF5J/Da3yhRXl+hJSyq33eYG5XQeCgUnj8m
         tReA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525961; x=1798130761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=UW5c/I5IJZFQidSxQctzaQc/UlKNuh53ifPKgahJY0gkDOeK9rjnD+KP674zUXeOOf
         Dk9UsS48veI2vX8mittds2Jv3Lofs6bMzVLG61uND8wvQfTjAH8HuGeZ/9nhybC8JeNN
         0JhlSmlvt/yDDTzc2Pabzwu1/uHxAA1ILWdGN7MlivUel2zUTPE3mRFQFwJUPmStTvIC
         7qCpglNyb8RXfgC5okuXCYhaZCOMeLAJODEw3rBJU/5pzRbNQVYs/lXgEYuvGZbVOTL4
         0pwz+6SX7zMfgagLDVFZKJih9H/NOC5Kz5Ly2+SzRHqbsym4l+cHrZujAvm/Rfeq6P3D
         +uyA==
X-Gm-Message-State: AB4q+uF5IhCJUllDJ8pHm67dzqB9dy2Kha2t+QAXbkq3Z1AnfLw0F9yi
	K9sP0Lr1YIQrHqwBHkfDfKefCa8t0TZiad3HC6rExnou0Mi0lJ0dwVRZPdydAptKp9k=
X-Gm-Gg: AZFdTZeRTQCunvg3Ciwnn1SbRZo/AQs8UTQVQSjlyQoCbC61RBiZ9ILz6sYgr+q4Bxy
	dnIlcKqO/XwqOVdYW7HByrxSvcqvmE03AxHwQ+zsasSKigMRM/1/GF6IHHBkh5O73HTKPRTEWDa
	QITxRGKjNNIE3yedVUBEc1IbQYXxSdp3JaPllw0hiC1Gutir/XaOfMgBrdv7NAi+jvHmFEhSFsw
	ctRGVrcCKg3Pdt0o3WGbgoapGZteM5H8fzE0K6+3jicVRN27zjTyC2F9SgkEKcXNJZb848WlDZq
	KQeCm7JbbbFh1/FfAQQmXP6Oi4Zy0I/QaD+lveBPL7ZAYTG2DFqNL74WB2br19LfWpxfmxZX4Bp
	stiII6rPTcWN3ICtIbCkUXGOS0QxqgjrAwrnn3pAFSWTuqLfFCRjc//f++EhT2+pAXp6lRXgWv4
	G4fkMeFk7y7ubpskpCdWUUbIsjbxytuUI6ks3gXWFhR/+H2RBPVlHPXikYSw801rpBB4JbIH2HG
	U1iN5kv2e2Kr+5AJNVX3MytzH6Sk9cizYghcY2T8iViZ2DcUBAUQuRUEcx1yK9pz1BBJI0BILxm
	3hYGB3VnP7HCjfazNaFX48VRBSGFLCffdZa2ic+lKmvnVcFF
X-Received: by 2002:a17:903:1b25:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f565e57730mr2310925ad.43.1797525960863;
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f56332eeedsm4487875ad.22.2026.12.17.08.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yige Jiang <yigejiang86@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
Date: Thu, 17 Dec 2026 08:45:59 -0800
Message-ID: <7h1p7flut4.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_084602_613354_3414ED54 
X-CRM114-Status: GOOD (  14.39  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Yige Jiang <yigejiang86@gmail.com> wrote:
> am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
> (&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
> same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
> does it once per probe. Each call takes a reference on the nvmem device
> and on the rtc-omap module and adds a devres entry to the RTC device,
> which pm33xx does not own, and nothing in pm33xx puts them. They are
> only dropped when the RTC device is deleted, so every system suspend,
> which root or a user allowed to suspend can repeat, adds one more set
> until rtc-omap is unbound.
>
> Use nvmem_device_get() instead and put the nvmem device after the last
> access to the scratch registers in each function. A failed lookup takes
> no reference, so the error paths are unchanged.

Reviewed-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8) on an AM437x
GP EVM and an AM335x ICEv2 (omap2plus_defconfig, wkup_m3 firmware
0x192).  Over five rtcwake suspend/resume cycles,
/sys/module/rtc_omap/refcnt goes up by one per suspend without this
patch, and stays put with it, on both boards.

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>

@Nishanth.  This file touches pm33xx.c which is under drivers/soc and
maintained by you, but is really about the legacy devices.  Should I
update MAINTAINERS to add this file (and wkup_m3) in this dir to be
under the OMAP2+ entry?

Kevin

