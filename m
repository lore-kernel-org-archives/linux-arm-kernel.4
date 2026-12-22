Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28981606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 23:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xU0IHoDm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2c6sKL5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=; b=xU0IHoDmfAPTkF
	020ZjldpWmbVtorYAUfGu+RohCsNtkIKZM2EQmKRlmE7uXHTMVxesNQOijywHLr7fLgHyrRt/Wybj
	M6kuxs8k3x7R9zLem2woo7nTEbBn1u7L3pI6F1SOj88nFz3v3BMLmdGtdaNDnv3DbnrpgAMW9vHSM
	nqsDYnJog6TxmaffXGXBDaTIE9GiShsPghhOn1iYSSNQZwoCcvboG4HzcbKrlPG1picGvIWNmK8sJ
	v6wNBySKR/48nfzOtq5+v6K+KENInFgN0yIJ4OfKMUqxyBtpuV+RE0aL7yr0R8CLAEUq2r9ym/9M3
	8FalzAHECeyOuZUJU1MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9kp-0000000Bo8p-0hdS;
	Tue, 22 Dec 2026 23:58:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9kn-0000000Bo8i-2UYL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 23:58:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B0FB8609F0;
	Tue, 22 Dec 2026 23:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85781F000DA;
	Tue, 22 Dec 2026 23:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983926;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X2c6sKL5Xrl19Jg57rcoB9hSTp6Qu/HsdqQrRWYzz9j+0lXLGRcm2ZRwARGB22L2N
	 2tctdziWlg9U1Suf8SBJk9OdlkLle3vAeND4QICnhQ5zIzVOZPv8oLcM+Fs3OrCFUc
	 U+65NinMOI1Apyk5Sy1ZtUzzmUYl2XYmSyXYBWSjn5ZNELdUwe90WLUhJISlH+3xQn
	 NWYucAE9225tEX72x0/c78Aqj5pCkC25XcK3ywWc1618tW/y0IlU0X3pK/U5k3UZmF
	 p6hI6R8vd2P2xg1YMScP1w6dQkEwbZlOh8NaXlMq+xUdnkAGXL+EsLOqezKBuBsdhV
	 1pX02vFgEcw0w==
Message-ID: <6116a2c7-3ca8-4bf2-a763-2074f5fdb40e@kernel.org>
Date: Wed, 23 Dec 2026 08:58:43 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216155845.2474435-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 00:58, Lee Jones wrote:
> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
> ahci_platform_suspend_host() succeeds, the error is returned without
> deasserting the power-down reset control or resuming the host.  Because
> syscfg_reset_program_hw() writes the power-down bit before polling the
> acknowledge bit and does not clear it on timeout, resuming the host
> without deasserting drv_data->pwr would leave the controller powered
> down and unusable.
> 
> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
> fails.  If deassertion succeeds, reconfigure the OOB register (as
> st_ahci_resume() does) and call ahci_platform_resume_host(); if
> deassertion fails, log the error and return without accessing MMIO on
> a powered-down controller.
> 
> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research

