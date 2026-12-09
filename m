Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F09606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTrs6i1t;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOoQNdXW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lAKGkK4FQ7nm56OqzaKJoG4GX2Wz6gqLg+04ewyxHG4=; b=aTrs6i1tM+hF47v4auJejAA+wk
	s0fg8Aicjy5s46fJpDV+bRxnJiLKgUE0E+Od34i+ErZpBw8WLRVF+vRV1gYSFFDvyVGIMj+r1tfhv
	i0Px9kLZyhsshw4M/iylaYTpRYMTJBD2GKFziyoIMns41o22AIJy51rbSPU8+M+Ms5+RQC/KH5nZm
	MMMmy4loRLywq56B2K9FZr6lMbHnxs5jd3dNV1mgtFROOqszVODX5AJTZqnKJLn9B5RqUI137YFvg
	AStNxzZGduHiBljvE25bEVmqrlKXsmc7roN4aSH++sEVI5j6DrO6IHQoDFr/yoQdxIwFrE3IJTrRd
	JoFJxVRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEWa-0000000BUG3-2EZd;
	Wed, 09 Dec 2026 10:03:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEWO-0000000BUBD-3OKw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:03:43 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3255E1476;
	Wed,  9 Dec 2026 02:03:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8ED0F3F7B4;
	Wed,  9 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796810608; bh=fVJGz2VX/p4RMpEqYn6RBjXfTdxFhHMbOPTTnJsVCIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AOoQNdXWTGcqDS/GWekkCPau4Q1Huy4mRjD+sc63X3KN6GHg7dpUwo2E85fPsIR6h
	 O3gLN6JaD79v4C4MPoFhZrTOn/MaS5eeibZ7SEWY7eiJNQSKPuglNSDHm36t+Bd0ZI
	 ygT2cF0AY6yIkqdUJAzJU7jOd/1vMKGRlm6krCn4=
Date: Wed, 9 Dec 2026 10:03:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Sawan H N <sawan.n@oss.qualcomm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
	robh@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
Message-ID: <20261209100326.GA8500@e132581.arm.com>
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020336_884148_448E2443 
X-CRM114-Status: UNSURE (   7.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:

> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>  	if (!exp)
>  		return mant;
>  
> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
> +	if (exp >= 9)
> +		return U16_MAX;
> +

I'd use exp > 8 here because 8 is the largest exponent for which
the decoded count fits in u16.

    /*
     * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
     * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
     */
    if (exp > 8)
        return U16_MAX;

Otherwise, LGTM:

Reviewed-by: Leo Yan <leo.yan@arm.com>

