Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F57D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 15:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kjnPmr3k;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=MVVJXRhz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mjcsIEFp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ek6l4Yx7NBUoqCAojLgDxFIuBFN0XON8FrX6Vp+QqQ8=; b=kjnPmr3ktNjkyQh0X6elSM+W2K
	pB30rcByLmIlLPdNdDnXYxakoooSLP7jNv5lROwn+upbiwnfJOmZf1wajcN2Qg2mlclqMeZNhvmae
	S1QyChotmgQGkNAShLG4EYYuRDYzz6Lq/6WeP1zXVOB2nIb2v6yi5OUZrBDO/T8nR5e5a7nFUwTaP
	CSxa5k4tvd4dNX6qeqa3pj9Crd0qgG79+PlwXrc/FMrjZjt0MzUjRFQGryaLoCwcJQF9Cm7zuD2tW
	eMBS8j7mA/lYgi2nELnL3Qi4nidHd+qJ+eihn0e5w62QbTf2TBUjjoazlTuSU6fMCuYqGDgvBilrP
	SSFY2+yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Nh-00000002gkq-1wt3;
	Sat, 02 Jan 2027 15:50:57 +0000
Received: from fout-a3-smtp.messagingengine.com ([103.168.172.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Ne-00000002gjy-0FjD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 15:50:55 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id E8224EC02F4
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 10:50:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sat, 02 Jan 2027 10:50:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798905049; x=1798991449; bh=ek6l4Yx7NB
	UoqCAojLgDxFIuBFN0XON8FrX6Vp+QqQ8=; b=MVVJXRhz6r4Ni666/PeYZtEp89
	b9rw/dYoCGStkzBdhJE2KByGC1waoDDF1CnD4eHJQec4RJ3CtVRfUfPIMv9KZzP5
	DOYxyMtBOuAIZxx4wfnmTlxAlY/oxbZTUFs+B8yxJSQ5AB5AhKQY1rgeY5bVybMB
	G2hxnC0L+ukSKejtexmoOrx7ryc7tORqF2/691FC8/WRzP1ch4q50fa0ShJ5Af5L
	9do8gFL9v1rZx1unl6LZza/JMPNCAC260BAerrQIPHdYEHAJiqCOi0hQsqHNrUzI
	g3Jz8Dx4LVsIElxoMFKYchTvHLa3Hry1k0YXn/PBMWJNmDPfYc6yRckmNj6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798905049; x=1798991449; bh=ek6l4Yx7NBUoqCAojLgDxFIuBFN0XON8FrX
	6Vp+QqQ8=; b=mjcsIEFpTGzEN71OCFrRaj95dH8BA3Lg4FrTBhDr7ugK7aeI5oe
	6QrqefWec5iIIi71Kos+Iy2cWt2AbvRZTipLXTiZGY+Z5jIJ7Ffj4sGMYwLfIjh0
	Inls5kYyoehp480uWAlkjDkZkI1BAIrtja3qzoXfLzAQNQWqgS5u2ZN7W6hzyfOH
	gKeBhb7M7q7tXQHZooYyTxLYVlOXPQ0MoxJuuOEe/UnPL15p6pKHfg0rJurwd/CS
	vhUOYSBUHpkRwLGS0OQ/tQCei8jcdOcl3eJ7+VBBBjCzhnGh8+iWq+XpdjUrkRY1
	wm4FdiKjqJtyZw08qZTfKytmx8jNz3SesaQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798905049; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:NwcZbFvklH9rLruFr0yQNgWmSj6PNvMFCsRxwvPc/TeN/fu
	Mrv7Lzu5VaX6jW6Ieur5TJnHKuyc40a4hWXZ2MNjnloSvNmVblXu9megDZ80TbLG
	vmuic29Mmd99TaAjSgMx1yg9PG7D+QJIq7DReoMRmZ6Y2VsCCfWO+gysPRnFLuaW
	xZMIunvL7kJwIhMexilP6Yk6o1JY7+I8SwZ3FOoAU2UuMVD3yoz/WF6pvStMvtNP
	rcJv5AfO9oe2hJV4szqgrgdBzwXbUniV49XFum/YZr2fmbs7Vnq9ucRwZ5N2ARc7
	zhGifuMKe5CG6qM7VzuRfbq6gJE+HhMg0YzzrIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4GdABiSHDzy/X2tmiO1IeiWMQNO35yCLal0zQnwNF9k=:0Is/+BULCiBJstpoeZcMek+IgU/ntdWwx2gLfIpzMNI=;
X-ME-Sender: <xms:2Rw5a6NiDM9cAvSF1-xxH_1Q5Q9TqfekHOpxz_HjQ03UWiPKGFZfAA>
    <xme:2Rw5a09v4HEu13xeIwON4Qt1ZTcbz_rwSPiWL25Zt4jsD9U3jWwPluna_0m5dFP9k
    78ymB7q4KJrDs6t5l9ApXNEWQWXmRHxBvbGaD5BnyPO5lOOHOEGKA>
X-ME-Received: <xmr:2Rw5azevJ8IZcbzXKvgRGZx89L93w97UHFyI-hp2KEGZ6l7JMtwxQflwz28o50Db7hac3KsoFMnlo0eISl5Y3dDT5KbGOCJkmj8>
X-ME-Proxy-Cause: dmFkZTGT/UhGhR+uBvXHnauK4LphMDYg9N4EMRpD+DCZGHsegK0NIFtIG9MVKqHItMrdlE
    NG0WFwjwKbh9WECDWoJD7xJFqGhlnQ9NVYyCMzF1aD084a3qEKLTt6IsZIfBrynDeLEgyF
    WvNN3Bu6bCwKGpdAfa0dHh7lJDKO4qSpsfO46tg/JOL1vbrhPjoIqixfLz9q53X4mgTCjy
    DszeW9qfGDuwpzI3+Zzn9OKp1MvKXdUNBMDFnXrQirEhUiBjBNlwOhTwOJNk4/euf4nkeY
    bWfMAvS2OkNgnsxD0BMPBfHuBmvBMeqzgBiSRF9X8Jymls65nGcj8L37zeffxIVtPIa0Z9
    /q2s5r512asRUfnuM2NwqGXHUCFSuPFuvBfsbKkc9p5mci+GUhlSpFyunTyWbrmuWSXflY
    5rzGb8jGg9FsBID9lnJFj7VKQrsyja/o9+f6VTh2NkIeu7Vh4egUuyjcty0gyxNsJhrsaR
    4k7zfb0AkQ5dnD8x20ovr9wY6opwS+Pic8u56Fj4AtMGCweY/tR0VnLg8ITSC0BIn5lir4
    CcVCZXQak4ozFdQhVYwInEEj2ZFrjNExXkQytN3V4V5MZXmXjGK3fX2KPRBMhXuEfCT8oG
    PY1XnhK1ER0B0Xl0thkcZ5WZTK3kRtUqyqliT/zA4z1DxFok9bFmc4Ym/i0g
X-ME-Proxy: <xmx:2Rw5a7zkuL3ieDWk73yhLr2QFUSbKSs4yhXWdCXq0jMLd_heI0RJuQ>
    <xmx:2Rw5awIhqFEnXuB6896FnksGDT6x-mk0bvf4jSH4P9niEGCAb9d46A>
    <xmx:2Rw5a1GPognvWR8iF9VXyhe9EFxCt7PR8ieT-E2gZnpQcRn44C_cEQ>
    <xmx:2Rw5a0_7JQX2VpWADF2LWdIfDPCUr3LRvJ2bwSoU2aYs3uAvo34Z4g>
    <xmx:2Rw5axqLtecLmBVoCrw9L_nxEkfBm81y2mOJfbt1g11MTxPcGwHD2kCd>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 10:50:48 -0500 (EST)
Date: Sat, 2 Jan 2027 16:50:47 +0100
From: Janne Grunau <j@jannau.net>
To: Anisse Astier <anisse@astier.eu>
Cc: Sven Peter <sven@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org
Subject: Re: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for
 sleeping
Message-ID: <20270102155047.GA1841365@robin.jannau.net>
References: <20270102103644.350119-1-anisse@astier.eu>
 <20270102103644.350119-3-anisse@astier.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20270102103644.350119-3-anisse@astier.eu>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_075054_450658_A505A3D3 
X-CRM114-Status: GOOD (  18.20  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 02, 2027 at 11:36:43AM +0100, Anisse Astier wrote:
> This fixes a race on wakeup, which is easier to reproduce when using
> deeper PCIe ASPM powersave. Its symptom is that bluetooth becomes
> unfunctionnal after a resume (until next suspend), and the following
> message in dmesg:
> 
>   Bluetooth: hci0: command 0x0c01 tx timeout
>   Bluetooth: hci0: Opcode 0x0c01 failed: -110
> 
> The observed race seems to be the following: in bcm4377_resume,
> UNQUIESCE is written to bar0 SLEEP_CONTROL, then we get a call tree of:
> hci_resume_dev() > hci_resume_sync() > hci_set_event_mask_sync() -> ...
> post work, then workqueue thread continues
> ... -> bcm4377_hci_send_frame() -> bcm4377_enqueue()
> and the latter writes AWAKE to the same bar0 SLEEP_CONTROL register, a
> few us later. Adding an msleep works around the race.
> 
> After some debugging on the unused peripheral info, a field seems to be
> used to signal the readiness/sleep status of the device.
> 
> An IRQ is also sent when this happen. Use this field to synchronize
> resume and suspend device sleep status, which fixes the race.
> 
> Using the debugging present in this commit, interrupts can be observed,
> but no sleep_status change while: (dis)connecting headphones, playing
> audio over bluetooth, sending play/pause commands, turning `bluetoothctl
> power` off/on and BLE scanning. It reinforces the diagnosis that this
> field is for {,UN}QUIESCE command synchronization.
> 
> Tested on J293 laptop / BCM4378 hardware.

Tested on j314c and j414s with BCM4387 and BCM4388 which leaves only
BCM4377 for testing.

Tested-by: Janne Grunau <j@jannau.net>

Janne

ps: b4 is confused by the per patch versioning (v2 for Patch 1/2 and
without version for Patch 2/2). Please drop this. I believe the
versioning is for the series itself. It's perfectly fine to integrate
the patch into this series as dependency and abandon the older "series".
Mentioning this in the cover letter (could be more explicit) and as
reply to the "v1" "[PATCH] Bluetooth: hci_bcm4377: fix completion
ordering issue" would be appropriate.


