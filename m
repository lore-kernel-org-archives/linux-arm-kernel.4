Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09501606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uFVI7uV1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnzQo+t3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cE4ovyFXsRE738YdjYff87CmjQ8vPPe1ySdYZ8QMcPA=; b=uFVI7uV1woQpEin81Y6RX1Mp9H
	YacJM1oC0QblT7sfGe/dPsSYzjF87xBtChZFaTylOpJLMEFrKiAgGBrLs4hU4tkMNOyvuN6UpODai
	XrIFfaOZOxnm+bR2ptJsyxHx9Kj2wgY6kya7N7cRYoSKC0ks1GC/5vZt48P0UasrsckZPKtKVB3AN
	e6bJG6l49yWGIZmcD7mLZZp+qeP1qBobt3y4aC4gYUVVEsuwdiwYzigZevZOHyUj5OaBsVZ+KQttR
	pU66cCuTX42AvFxvXQ9CbMHMMMyf6eP/kgPM9pSeXfWoyMf7a3MRSMGzMxCgMg85wJinPjoiHKSn7
	ES76QZ/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKk7-00000000PBo-0SLt;
	Thu, 31 Dec 2026 18:19:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKk5-00000000PBi-0tp6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 18:19:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36CC1611FE;
	Thu, 31 Dec 2026 18:19:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362D21F000C4;
	Thu, 31 Dec 2026 18:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741151;
	bh=cE4ovyFXsRE738YdjYff87CmjQ8vPPe1ySdYZ8QMcPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LnzQo+t3WibdJXlN3Zsa4zFX0y/aaBnOBPSa0fFSJDAONwg/xEBWAiE61EC8oiLm9
	 DGUz6Q6SWvaOaxX+xSqWO6f+B+/6V+JhRmQ6fl7G1NidpWCJuiGe1s+NGGpTiqcUXh
	 DmAHty95K7e9j2La8BgySrF6pZj4FXgYu7tbsJKUx0RQl7idl1WrNOcXpGewN3nT4x
	 zZPSNRtBXfZkS8/l6z6XRZoJcxNAog/U2nKDgGa0f+SuBKwqRnVJCftELNBkcL6V24
	 i5d2ywOrFok9HHCcReh+iqhsY2NLaG3Igryn01qvDTNMZaiR9K0ovpD7x++Tca0fq4
	 62u4YwXa34pew==
Date: Thu, 31 Dec 2026 18:19:08 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: [PATCH] firmware: arm_ffa: Set 32bit mode before device
 registration
Message-ID: <20261231-heavenly-boar-of-abundance-ecea68@sudeepholla>
References: <20261230025144.140042-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230025144.140042-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:51:44AM +0800, Jiangtian Feng wrote:
> ffa_setup_partitions() registers a device before initializing its
> mode_32bit flag. device_register() may synchronously probe a matching
> client, which can then issue a 64-bit direct request for an AArch32
> partition.
> 
> Pass the execution mode to ffa_device_register() and initialize the flag
> before publishing the device. Compute it from the FF-A version and
> partition execution-state property, pass false for the synthesized host,
> and remove the post-registration assignment. The v1.0 client-requested
> mode setter is unchanged.
> 

This points out a good race condition but the fix is incomplete. There
are other issues as well that needs addressing. Basically either don't
let the device probing proceed until this driver has finished setting up
or don't publish the device until everything is ready. I will have a look
in detail.

-- 
Regards,
Sudeep

