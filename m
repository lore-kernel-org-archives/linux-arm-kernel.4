Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CED606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2WXlojLY;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sCV8aSZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZcdV6+UxlaKnqqYWhYN55LhbLsgskz4HltmcJcyac4s=; b=2WXlojLYpVpA4l
	8BH3+IGNW1TRD/HTi3vFU5cLx9H4u0xncDvfnIjaP7tdEF1RQZr3v5xXr5EfNEGMRGk5CkCfwNJES
	3oEMMjfLXaq6MscmB63eofjmgj0Npf54Gv4BzSWYAG9FYzHUzD3YW9G0ingdkNwcaVTG0oB6r9cI+
	vuC0qzyaL1oDQGfmTJkk5qfqrQJAaSTVPUAnSxe7/cE3XsSRpeLEReqH6CgNKkhGBp3HsB3II5HEJ
	U6HfgNAw4GxtrjXHSagP+M6SpuPJTwQH/G0wmrFa1ov2M/503tF+QCY3U3j97Wxc2OGkjUPnKolYd
	nppgA24GGp+Dn8d/ZMKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl0O-0000000GZqy-43iI;
	Thu, 10 Dec 2026 20:44:44 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl0N-0000000GZqT-1WC1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:44:44 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jll7Y5Vwvz1XMYJN;
	Thu, 10 Dec 2026 20:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796935477; x=1799527478; bh=ZcdV6+UxlaKnqqYWhYN55Lhb
	Lsgskz4HltmcJcyac4s=; b=sCV8aSZzYZGUiRBXT1ZfOehkRC9SBc4wSFdTacXk
	geBU4WERzXyS4tFg4U8hTMfnk0VVciKpEDO0+sX8nGPsww+I+QJe/pG+WxVrJKDw
	M9GwR2PGBEevf7gvmjmPuEb/qzym+NE/Mz472qiUgOMDct19Sh3mbFBPEXJDeeOQ
	9dafxYxHhxHW+0An5HPLt3jGsAKGFFNVWcuKsAXWrJ5eOWUfXJet2guBOOehE+sT
	t6XMLV82nT3pBMjXh04AleEG5Nc6tyDsCUcY33cuIdR+kz5Lk9348riowKR5hZHu
	5DmxAoQE5dMJA28VpmEdBffmaHOsAEUrF7zRYu/cx+DmlQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id js04GYe1IRk8; Thu, 10 Dec 2026 20:44:37 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jll7T1bJqz1XM6Hv;
	Thu, 10 Dec 2026 20:44:37 +0000 (UTC)
Message-ID: <a77ce51b-38a5-402a-b406-b796f74238eb@acm.org>
Date: Thu, 10 Dec 2026 12:44:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: ufs: Constify struct ufs_hba_variant_ops
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Alim Akhtar <alim.akhtar@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_124443_433242_9046FF91 
X-CRM114-Status: GOOD (  11.37  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 11:55 AM, Christophe JAILLET wrote:
 > diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c 
b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > index 454ac88c357d..10a139dd8a0a 100644
 > --- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > +++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
 > @@ -21,13 +21,13 @@
 >  /*
 >   * UFS DWC specific variant operations
 >   */
 > -static struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
 > +static const struct ufs_hba_variant_ops 
tc_dwc_g210_20bit_pltfm_hba_vops = {
 >  	.name                   = "tc-dwc-g210-pltfm",
 >  	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 >  	.phy_initialization = tc_dwc_g210_config_20_bit,
 >  };
 >
 > -static struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
 > +static const struct ufs_hba_variant_ops 
tc_dwc_g210_40bit_pltfm_hba_vops = {
 >  	.name                   = "tc-dwc-g210-pltfm",
 >  	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 >  	.phy_initialization = tc_dwc_g210_config_40_bit,

Just like in ufshcd_pci_probe(), please also constify 'vops' and drop
the cast in tc_dwc_g210_pltfm_probe():

	const struct ufs_hba_variant_ops *vops;
	...
	vops = of_id->data;

Because of_id->data has type 'const void *' and ufshcd_pltfrm_init()
accepts a 'const struct ufs_hba_variant_ops *', keeping the old
'(struct ufs_hba_variant_ops *)of_id->data' cast discards 'const' and
triggers a -Wcast-qual warning when building with W=3.

The rest of this patch looks good to me.

Thanks,

Bart.

