Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F8F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bMeGURTp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ft+ymuRs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=; b=bMeGURTpS/y3AH
	yZ5Dg2KHexrDHsDIte4yApx7BC0+dvZ1JawWfElrMiLXE/sramihY9Y7GZIVb5RA8y2DTyo0JRjxo
	ynMBTQyy5SZ9Hcnfgwdlx8PU8NRX6Zx1jlwubcTiP/wGHJKD9YHOXgK/QyX5x7Xx1Wp7DxQnr8342
	HUttn3fT7mVC661IFI4IIA3N3zEDJ9JuwOirzhOuezn4QvcCtpFyc+txRth24POt/kZEWDWalEZv7
	HfW1K84IJ+W94bwGltGIRkK4B7SgK8zXimJ8BTc4fc/oTIoKk6hsbGrWK78omSN8I6clWUk6jlPED
	Y/4ji5EvH8QOtojxNs1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMzY-00000009nmz-2q4B;
	Tue, 15 Dec 2026 07:30:32 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMzW-00000009nm9-1PeF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:30:32 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so190321a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319829; x=1797924629; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=Ft+ymuRsYm/cDE9weM/HcNyrG4z3u0j4TFF5X4l2J914f38iYCFK9hi3yPsh9fxEga
         kQ0LHnl0tf9BMYUrOafuCqRPHNqCDmUGl7g5/ROkdSb1PeAMPgg0gegkmHVVOuykYmUB
         Y2VYiuiHlUWo1o6vwpSAeWpZiEo1SWcEDnz9QHT4nIWe5L1dYRJlHTovLu3lp5e1ATKJ
         ubHrKjpMMDlScAfhsxt/2P3ARbfKeD5rkpFP9DeWEApSem33ESIz6tvmlZa+Pq0xrtVC
         CSmBZZ4sXcSmcYzNOxhb0BfkyFnR2QSuzwXjn0lNjcqU9ajcvv4OEQvlUFNMmWXH4C/J
         47uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319829; x=1797924629;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cvCuovqJEDs3E7rIOrfMZDT3Vh0xsShF/AQC/W18X4=;
        b=DbrsncDJ3h+8z+O2MIrGS2Zx0BZB1a10BA4U8FXmmnWiIIEFB7LVyuAn5+XsHgAUZ2
         C2qlRUO8wl3/H5CVAhEBugSICOMlFFnp0ibWVmXtVLCYadr+sAXQp3DVKqekzrcQwmSM
         ObzA01qC0pyCsY3w+g5fuw/T2hBC7Jjhju9slN/MfN2Riw+iVcb1UJq1neC93o0Pd304
         H2kmpmuxI3cvLNBseChH0ucjJgjw+uWqK0FZvoZWDQHa601X6zawlrC3tc8dE3xoTPxz
         CFYUctRg1zKjLGKGPrSky003jHGfjgfoaxPc5dCEubURi3BX40NNsy9B2g3YuiX9o31e
         zqSw==
X-Forwarded-Encrypted: i=1; AL+hErGrT3uLNiuQYz4H50g72vniWNbztEBClAD3Qk6EW+MB6Gk5TUTZA4LvKfR3xF2+W1srtDKswd7QrMhC3nnNHMlj@lists.infradead.org
X-Gm-Message-State: APuU4Z8blY672BfI+Fx2P+5zo4Rcg16BTa4dGtlJC8K97J6ipgwlkFyA
	q0+fkHyDJq6XnG35PIG5QTKgPGpIjNeei+z8fZp4C8r4Pc2vMXz6KygX
X-Gm-Gg: AZFdTZeDD3lCvLkdtuEDRQwHXpaQ94T65Hth4jtpMZHtfr9lorI0GAb4fOKsT3EGShZ
	nkIJKOxoM508MkZHBfKK7X3xRnySxKffEJ5lcv0yaFT15EcdLVWYnkH3DF9vqEnuRDT9Ali7MYa
	ONPVWA2l/BmlCbsfjFRkhxTTcb3Y11/0AMydeIZ3gheUM+5XVTPGp56N2eTa1ZDepxSBmmanXsd
	5uWgx8tLG4dN7k/O+F/fUrXaM1VmxRzWgXtL3tJvzoJqZzeVBNFVrUks6FkHrzfN263L8sfd+Pk
	58xtmTlOyud4i9N9rlk83s5yLyqvGoeDamyYlF9tGYq0WVp0klRVpGdZ4VrfX1IlWGPGhOIpAQJ
	ofy9Yr44/40vl1i9kAIktzZZvu1Rf2CjQoUwFcZM4OyjPTrwDxA4Eyxto/Dvt3BGkVD+otKspIl
	1QWp7dZaxX91nm1VKk4njB49UuQDz/MvtHDFsaRAhS072GOazrYktvxTaeMVkIvzPbIk/RDu8it
	2RtEcgtpNjLm0e0hAURtuzqr6qnJaD7QHt150NDBZQ8SUvnAQpcwh5Mqrt2F/g6X/GXfNXsPoCM
	mXatA58wsNDAt6DrqiluOFTIEXM2zIeLVRnoXrFVezmC9B9hZ6DnwoLGfIJx+Mx5vSfjP31tUsg
	lScWyP9/vjfxEPVYvSynmSMKsOS5/IMW7GNiAroSL8Z+0WsP8wKUcLiLKQgt0eBwOlOhe1cRQ1U
	kQVUMcyC1uyyJgaKLKrqeHrEA3Z9+kVbAZ35TwN8eRu6KItHtBjpFdRwZ1BO1OVt7ztA==
X-Received: by 2002:a05:6372:458d:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-42707bff512mr1427093637.67.1797319828965;
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
Received: from lcwang-Precision-3630-Tower.. (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89d2sm840244a12.1.2026.12.14.23.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:30:28 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: "Thakkar, Devarsh" <devarsht@ti.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Menon, Nishanth" <nm@ti.com>,
	"Raghavendra, Vignesh" <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	"SAHU, JEEVAN KUMAR" <j-sahu@ti.com>,
	"Hegde, Yogesh" <y-hegde@ti.com>,
	"Sadik, Shaik Mahammed" <s-sadik@ti.com>,
	"Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper display controllers
Date: Tue, 15 Dec 2026 15:30:03 +0800
Message-Id: <20261215073003.3145228-1-zaq14760@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ax-zZGuTCiZkyrHR@houat>
References: <20261019213726.4145532-1-devarsht@ti.com> <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb> <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com> <ax-zZGuTCiZkyrHR@houat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233030_379230_8F43C856 
X-CRM114-Status: GOOD (  15.17  )
X-Spam-Score: 1.5 (+)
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

On Mon, Dec 14, 2026 at 01:26:39PM +0100, Maxime Ripard wrote:
> I guess part of that issue is that you don't have a compositor that
> always run, and maybe that's your issue right there. Having one always
> running would solve both of these issues.

Hi Maxime, Devarsh,

I'd like to share some experience that supports this.

I previously wrote a standalone DRM driver for the Mayqueen
PIXPAPER-426M (SSD1677) [1]. As discussed in that thread, the plan is
to fold support for this panel into Devarsh's SSD16xx driver.

Using a downstream version of that driver, I brought the panel up as
the primary display of an RK3588 board running Android 14, with
drm_hwcomposer and without any custom KMS properties. Since the driver
uses GEM SHMEM, drm_hwcomposer imports the ClientTarget through its
regular PRIME path. (The slides also mention a CPU-copy workaround in
drm_hwcomposer; it was only needed with GEM DMA and is no longer
used.)

SurfaceFlinger acts as an always-running compositor, so the DRM master
never changes; apps starting and exiting are handled entirely in
SurfaceFlinger. Screen off/on simply disables and re-enables the CRTC.

The main kernel-side gap was not a property but the vblank and commit
completion events. The panel has no scanout or vblank, and a refresh
takes several seconds, so the demo driver fakes a vblank (downstream
only) and sends the commit event only once the refresh has finished.
drm_hwcomposer waits for the previous present fence before the next
commit, so the pipeline throttles itself to the panel's speed.

The driver currently always does a full refresh with 1-bit monochrome
output.

I presented this at OSS Japan 2026; the slides are at [2].

[1] https://lore.kernel.org/all/20260529-bar-v3-0-5c2ac1c751ee@gmail.com/
[2] https://ossjapan2026.sched.com/event/2YNRL/

Best regards,
Liang-Cheng Wang

