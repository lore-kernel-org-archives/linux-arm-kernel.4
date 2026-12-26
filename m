Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA23C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mY+5xbML;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=w+DYcr4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2J56bHooeypMUtE0QOoUaRmVfNonNUR+0r/KsHU94sk=; b=mY+5xbMLShe6xl
	xeMriI3Bp2L82aGRUvotVGuhPmVdancHw97HAFEWhQs9ZsMAZxPSRrpSXF16on6S7xu38sXx/xGqI
	AU1PNv4jCcEx0rpe2ZjTiTQGaH/MpfAPAo9BaC0NSHIPisrLcn6K4PnpiYm+9ESEN1rnmmiKlqTz/
	GC7/qEs7S0ncymOvYANhlGmEqti3cyegpLFSwSHoftPpR9WrkUNZ5D2Ha2NpIwUfaxIh7NvQSs4jF
	9orV5cr9Gq4uPiYw67XxFB3CWgZLUP422SZQ0Z41RhJetZ14cWQytnq+oCIi/jcL2e7hC2Jgkh8oB
	CGhcbnARLO6Sz1Obn3Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUix-0000000Hapi-3HFW;
	Sat, 26 Dec 2026 16:34:27 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUiv-0000000HapM-3ZxZ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:34:27 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxSqP4Hk6zlfpMf;
	Sat, 26 Dec 2026 16:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302861; x=1800894862; bh=2J56bHooeypMUtE0QOoUaRmV
	fNonNUR+0r/KsHU94sk=; b=w+DYcr4vpVQaNZZE7IXW8rpmH12FTleqgJL2VvA7
	DGTccQn1vOsNOn4ij3cDWYsZTvjKCCsT5R8GeiMRu39do35PLQ/VfyBXX8VwAyS1
	S2FtgqPE74fgz7dEVU8IAbXJmt5ezSQsVblFbzhUJsfjkTsVzF9OeGHZ5L7Fhfq3
	zzjWECoUYyZLB5tZ81oFNFX6Qbm3Y9lUIA6Yn2jBZqQC68ZqGykMKQqaOIkLWLwp
	yTQwastKiClkU7U7X1s/935BL/5Y5VAFyoMmNS9ixlnTQQ0OAd1ApvFbuaSUcunF
	Lr3UH5O4qoUqCB6hIVpL5ueMO27M1rPeiJFqZ47QL26AJQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Tr-7-uj2DDlw; Sat, 26 Dec 2026 16:34:21 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSqK1HBSzlfq9x;
	Sat, 26 Dec 2026 16:34:21 +0000 (UTC)
Message-ID: <f607f976-5e98-4707-a8f9-a78ece7c6ce5@acm.org>
Date: Sat, 26 Dec 2026 08:34:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] scsi: ufs: dwc-google: add Tensor G5 glue driver
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-11-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-11-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083426_004238_DD55DDDC 
X-CRM114-Status: UNSURE (   6.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 08:19:09AM +0000, Andr=C3=A9 Draszik wrote:
 > +static int
 > +ufs_dwc_google_negotiate_pwr_mode(struct ufs_hba *hba,
 > +				  const struct ufs_pa_layer_attr *dev_max_params,
 > +				  struct ufs_pa_layer_attr *dev_req_params)
 > +{
 > +	struct ufs_host_params host_params;
 > +
 > +	ufshcd_init_host_params(&host_params);
 > +	host_params.hs_tx_gear =3D UFS_HS_G5;
 > +	host_params.hs_rx_gear =3D UFS_HS_G5;
 > +
 > +	return ufshcd_negotiate_pwr_params(&host_params, dev_max_params,
 > +					   dev_req_params);
 > +}

google,lga-ufs.yaml inherits lanes-per-direction, limit-hs-gear, and
limit-gear-rate from ufs-common.yaml, and ufshcd_pltfrm_init() already
parses lanes-per-direction into hba->lanes_per_direction.

Should this copy hba->lanes_per_direction into host_params.tx_lanes /
rx_lanes and call ufshcd_parse_gear_limits(hba, &host_params) so those
DT properties are honored?

Thanks,

Bart.

