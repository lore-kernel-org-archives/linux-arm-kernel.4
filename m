Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A25F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXDaRAFK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IV+2AzWU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iNgAhoc9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zXYcPDeTq5IqdiX4wN8KccgzyoJn3dLIT+JAiqUDsag=; b=PXDaRAFK3lGcQaj1Sbpeg/Q+n7
	R58rHk86BdwtNMquJxax8C4sa4K6SKPwm4aBs49ErWXyFexF7cUDH0I8wjcByv9IK5VNsiS6PlfpO
	S68kPZRxEvdQOeyknyPU0/JbgDLU1V59NRZVw7VB75i2KzVLkNJSqjmwaCrTA3LCjl0rc9GHL4fly
	jf+okoLVAhSXklifG90S4baQQKKa15xTJ4jx1oAAP4ER/WOA5gHB2TDY5v/obvK7yVqDRsCXYM0G3
	MtkXkjUWr7R0Aqg76MSeiOpSnactKxaWMDKluG/6S15RbCMX3JhJ+HMJrZrJAcgR7Vpe6Vd/6QoEn
	a50pBH9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXAI-000000014dn-1IxW;
	Fri, 04 Dec 2026 17:33:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX9g-000000014ac-0xaI
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 17:33:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=zXYcPDeTq5IqdiX4wN8KccgzyoJn3dLIT+JAiqUDsag=; b=IV+2AzWUVpTCJHt0/TuacZXpVA
	ye3YkP/nwqtzRJ0bedjr95xQdoP4prYeVRDuKvyFDihGTvz7GFwfNkXfGmA90ULNyDILYnAi7mXwf
	qp/+D6y0UAO/gamVDYRsfFrveck7JC2BrjfA8TdLRP5OPcWYEMKdbuCdXp1rPtdNwdocg+e+7crwF
	d6yklJmyEuV9l9rBIfvhD4Kylt00o0eeNff9C6x7LNW3vLkRoCH4C5Ff0lO6wsbB1YC1iPIwvD9ie
	uX3CHjwQ0KG/306p20UH+zQhnooDvz12OV4p4BHiTwGIAL1OWHPl7Nthl5uOR5LdkYjAF6P6kdeaL
	L+gKga3Q==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX9d-0000000EdTW-0e5u
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:33:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 75DD814BF;
	Fri,  4 Dec 2026 09:33:00 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D30AE3F86F;
	Fri,  4 Dec 2026 09:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405583; bh=qlj57rHDdYPxTugxBGDgYowD6xngV05W9Mojpza9Tts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iNgAhoc9/jysDd5WjV8Wp/KQ69DvnhORYmMZ293M+wbTTinGErb5Q+uDuNpyls66C
	 x91BQgXW7AGkffUY0xxF7KKH3uPvjScraFRWiPD8cXAFxaXspp5kPzbOCeSttwBI9U
	 BGDkjiAp8V7m6A+YKptobpSOC4IYsspdEg17Wvos=
Date: Fri, 4 Dec 2026 17:33:00 +0000
From: Leo Yan <leo.yan@arm.com>
To: iav@iav.lv
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Petr Mladek <pmladek@suse.com>,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: Re: [PATCH RFC 05/10] coresight: cpu-debug: Do not sample a core
 that is in reset
Message-ID: <20261204173300.GH3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-5-69d3ad1e0fc8@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-5-69d3ad1e0fc8@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_173305_356833_8A4FDB0B 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:38:42AM +0200, Igor Velkov via B4 Relay wrote:

[...]

> --- a/Documentation/trace/coresight/coresight-cpu-debug.rst
> +++ b/Documentation/trace/coresight/coresight-cpu-debug.rst
> @@ -182,12 +182,12 @@ Here is an example of the debugging output format::
>  
>    ARM external debug module:
>    coresight-cpu-debug 850000.debug: CPU[0]:
> -  coresight-cpu-debug 850000.debug:  EDPRSR:  00000001 (Power:On DLK:Unlock)
> +  coresight-cpu-debug 850000.debug:  EDPRSR:  00000001 (Power:On Reset:No DLK:Unlock)

I'm happy to just print "" in the non-reset case, but your approach
works for me too. Either way,

Reviewed-by: Leo Yan <leo.yan@arm.com>

