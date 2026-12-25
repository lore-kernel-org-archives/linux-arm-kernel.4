Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734E3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 21:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33vRTqw4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrD6FkZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vBFdf6PX1EGcCQ5k68pI5xk6QY5CKbuRSybXMY4Fl8A=; b=33vRTqw4vaxCHn+/ohPij9mLPe
	SwBbDAPNHyg831pT+p+COlsz/KNUCInbWb7lnAfOIyLRXvfo7FlYmYHUFIwZ8+ue8r863ragbgaOu
	9wUBdMJcxrEya8k31GnWr4ecJDJmMMi7VMBoWPYLT+g5Cm4/vAaHGKD9elI0FhIVdvf+o933AtWXk
	en2o+NFFA1l3Fp9NM/7VjXMpWxkUQhly2KyJBS5rQiEsdeO7WMxf1q5sQt4vDZDjFDAZ4zOR5rXeM
	6UzKagzURnA+5rmxxXB0Uf1rJxFp/7UDl72CBSk2IaCZoUEdTu8AsrzF1pvhO0r0E8j0gpamy4I6R
	DNLuWYgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhCqL-0000000GllA-3dAV;
	Fri, 25 Dec 2026 21:28:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhCqL-0000000Gll4-1wPx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 21:28:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA3B9413E3;
	Fri, 25 Dec 2026 21:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEEA51F000D9;
	Fri, 25 Dec 2026 21:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234132;
	bh=vBFdf6PX1EGcCQ5k68pI5xk6QY5CKbuRSybXMY4Fl8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RrD6FkZjDVhhlLBjphzDTJ5Uxohyf1KnA4Bvd8k3fkaVmYmPgf4Fk/Uv7g87JxOtN
	 BlsYXKssgZNp82u/TR+Gf0ESmC3YZp2gBz3J9aMu3yEuhh2AnZtJ+HGTThGSttrLM3
	 uE8TEl5E6k5cFMPt6RvT6/SKSWCEDl4fqMU/5fsQOeMI8rHbQMxRXBUOZ7IaJprM1q
	 a3zH9wMtsb8DIQ5DuoN/x5u1e5gJLX3ABybH2MZMASWRhp1yjUbrdxHne4R7nGx+rc
	 EBgVH6nSGhXw6DoHju6+YARzeRSEl3vkr2MBxklRRFBam2kwYusAsuk0i4UAv1JC+p
	 Hyh4Z7fOi6Ktg==
Date: Fri, 25 Dec 2026 22:28:49 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>, 
	Cristian Marussi <cristian.marussi@arm.com>, Ulf Hansson <ulfh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>, 
	mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration
 from OPP table on SA8255P
Message-ID: <ay7f0hUqiaMyL-hX@zenone.zhora.eu>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Praveen,

> Praveen Talari (8):
>       soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
>       soc: qcom: geni-se: Add helper to set SE clock rate via OPP
>       soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
>       serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
>       spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
>       i2c: qcom-geni: Vote for SE clock rate using OPP
>       i2c: qcom-geni: Use common GENI resource initialization helper
>       i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

on the three i2c patches above, Sashiko's reviews make sense, can
you please check them?

Thanks,
Andi

