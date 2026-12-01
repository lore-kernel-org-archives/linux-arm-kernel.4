Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A461A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ghFWDP1s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ3ZtLIx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCrRgo3N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=; b=ghFWDP1s9g3nIB
	f49W8woUYto0BfT3f84zsNTjC9KHveCXbwSeTmgB3700i02qG5d1tLvf8MGsmOJyEJx/IcOfp/k1P
	yGA1azQt5tzrXHShVuawJ7fcMMDH9WHku/HN0eV3UzvTswTdpd9IuiMhqjGPCy4ZJ/NIjAHEuaRpD
	T5d5H80V3RUr3WZSV6UQ0ehISsl1cZS/XbpbUBSfWVqVoNx4gZnRHi5Eti2SBkxxXkvAsZseiWwUF
	eeY+104iwHU9TRfcKwN+hyTrh0dP6v6iyqXFtwtZgiGBSJDkvbWm0nSFR+CFgt9M1A/Yf2QEElPjs
	ecvXfhtrthIkBM0IN85g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTyt-00000009HPp-265a;
	Tue, 01 Dec 2026 19:57:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTyp-00000009HP7-1wdY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:57:38 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0rG82540087
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 19:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=; b=cQ3ZtLIxOG+mWqUi
	nYRAIi92bUMyAbUrgbizjPBQ6VGgY4NbohkSlKI3dNi3O0os/N9V0kjYER258eZg
	sahr3ccYNjlxcw791dX64MMH+Mwim51t36071b73Uw7hql3kIGizHxawjdR4XcIU
	tcOfeHphZ5KCSlHMgHUOYwgfWMLObQvFVeykJZOyos2npxcfcxcH63yESNI7U20z
	v+2X+YEeuEUTGkYq9+MCLk7HiLKuLZLfO/7G8xCCqge2hqiBsF746Hlb/NsonCmi
	uktix7VvP9By3xMQG9MxJhZzGJUxMTW2wWzt/VNZ825he6bONKzTMcig4m4VksxZ
	NPmckg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vgrhb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 19:57:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14159233eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155054; x=1796759854; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=;
        b=GCrRgo3NeyKtAbl+di+SUfIT31O/GCzAqDqeYZgxCvyvLYFGBfVY4tl1CCipWTVg4z
         UT13R9TvjAclqFijt3RDIxBLoluNm1MM1l1N07pz2XSTOJGBojsKdYBrYxgL68+paSzL
         W5+GnA1tWUm19bjQmSIIeG0+3SuUPuqq3FEj9+Pl6rT1gC38EXRNZpTRcT2XXuo7Rc9m
         1B1Elp48Zo/KYuwx5sCVkf+Zk2qeDF8sMNOZ9n9Jf7oXMc5n9thj+tLbKbdwxyRwb4l2
         wXIhUEk4tvK9LtLyiuLh7cmVOvovojjdnA23o/aI7RiOWGqv74YOyoI2lbKn2RoWQn2R
         vS6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155054; x=1796759854;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=;
        b=dDdIkvLG6EXdUN8iAedphPkvIWUNRjs7phtziGc6KYZQTvvXR1ukMcKLgmcC9QiCvl
         X+010xBwtzTLiS+ZLTfVUlWcNPyJ4D1WdqBJHlQTLJjGwoSdWGqUvMQGy5SkJbdLovC2
         caWGMPZDOejw22GxRvJdrUJncn3+Lwe9yzqM/s2Iec5IirK1vHiJIZtCpz+OP12UTCp8
         /eMcgbhsOMg6nP/EA9yL984um8jKQP2u2H4A4oe/tGtiSplKe+sgRtQnJXl8p+/OGM3x
         3/1+E3TDPYyWuzidd5LqicdFmWHKQ0dux/+rzxqzJQdFWx/02og/hJPfZSKbwdLYjXhC
         xI6w==
X-Forwarded-Encrypted: i=1; AL+hErFakUMRf1gbRcylDehTbqDehkp0HxkHqPj2xToQMgWJinVHvKUv+RYAmjLcYydmq46I2mWp6/ZSpJIQwRG2ykCs@lists.infradead.org
X-Gm-Message-State: APuU4Z/q0zUoDEn3scy3XsbxN5XCoOeljXPXHpAvVt4ysxOXU2ua+Dzf
	fHRyJ1XUMjbeyHIK9BjYwpc1D9iNV8O37oHLdx5pWywDXgb2YEQzl3BTlcSOgPzMBubs2t8Yr2x
	FjmcZvbwABqHBtXIZEq3Chzh1vd4Npdw3xq4AI36EiLbU/S+vWmUlgaNRNFDuDoC0ucQRKU1pP/
	8v2A==
X-Gm-Gg: AZFdTZd/KKfo/z4P2rh0EwkYsoWVqKysFecUrvH7BGD796Ye3QQmY3Hasq7yDqCnHFG
	xp37h6Kw5dh9CdwmBFgJGaJ0X0eSlEIge1rbXFpq2OUP72JDg6to9LhQvcOR9B0Q3Jzp2mwGbXt
	oRr1T5cSkfaX0DkrFRPLZFkh3wsY8WGoajA2+HhJ5hP3p1np0bb9a11k+T1zQtK02Qmp/sWEtxZ
	QHBI9XGbkJ5BOcNL4mOCGywlg36zaTup26zihX1DwZCqeQTD+KY4M3AyvxDz1HJP2FFtPWTQnwa
	BkRdoHuko3HtPzpnqNQNu130xGqVw3gF5SMwnI5nIfzaXHET8DW3pvjJoeiKBIyUg7u6chQgMOV
	kdf0O3/bkq95LKwdHHUbXaL1QCgOBxB0JO3xMuZJkY12KyT5RXhuLPw4KtRBo9s9xbOQu/i79OR
	6qT44iKjOhniTtuBYUbMsXV3vlPkk=
X-Received: by 2002:a05:693c:895b:10b0:385:cf42:9b98 with SMTP id 5a478bee46e88-385cf429dcfmr37060510eec.34.1796155053597;
        Tue, 01 Dec 2026 11:57:33 -0800 (PST)
X-Received: by 2002:a05:693c:895b:10b0:385:cf42:9b98 with SMTP id 5a478bee46e88-385cf429dcfmr37060486eec.34.1796155053035;
        Tue, 01 Dec 2026 11:57:33 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm37648295eec.27.2026.12.01.11.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:57:32 -0800 (PST)
Date: Tue, 1 Dec 2026 11:57:26 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Suzuki Poulose <suzuki.poulose@arm.com>,
        Steven
 Price <steven.price@arm.com>,
        Sami Mujawar <sami.mujawar@arm.com>,
        "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>,
        Jiri Pirko <jiri@resnulli.us>, GONG
 Ruiqi <gongruiqi1@huawei.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown
 <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 5/6] attestation: providers: introduce FIRME
 attestation provider
Message-ID: <20261201115726.00004cd6@oss.qualcomm.com>
In-Reply-To: <20261127-firme_interface-v2-5-ab88b2d0b4e0@arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
	<20261127-firme_interface-v2-5-ab88b2d0b4e0@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX/3tdHY2aiB6+
 WKlfwfXhN+sUZYlSXEgKyPA1iUcIVjRuMTVRSLWCfJ+sciRVfm7jg0ZXM1ENk/8jFJmPhoUTADe
 ABGC8pxHfxSJUQtuITeBEXcVUEQJp94dHvrxg9gsvpflT4byAczKjlWTDgkbHcAhB5JJT9xReCn
 l+kE7U66uc3ERDG5Ou2JR9Pkpn5nNjztvZ7rQG8zVruoUWzH7v2U3fM2aIHiU1DyEIYEFIrS/4r
 V8/P0qWq6ELpTmm2uFlkR1P/f7jPC3n5vml/I5KfqP58eNiW4dI5S1qLaJ1NDGtxxLpHcxnKR1N
 HRnBkGUyUrwHv+MZDpMPxqLthaB5Ple8XEcUCFm0gcGwDNFL5x/S9FbHzBNvmxYDTWGm8mgTF/t
 A+AF7sA6HK3CDUT72onAg+GA4QbV9saT6VFFQ5B0UCxjwiBcb9s4QTFpcSBQUMw8XCRvp41ZNkV
 U5u0fHPZ5k/PnhF6E9w==
X-Proofpoint-ORIG-GUID: xEdu3elxBtmwriU9VeVRZVjAMcrSxbn4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXyzZypCkrkJQz
 ou7TiPPhydAp6UaAx0iiaGcBcbFs1wGVzGrmtNcFUafIXemS7cUQZp+NrQblMIQhMT0iueExv7E
 HKAWiIR8hQrqhrywnpW7esPBDP13xyo=
X-Proofpoint-GUID: xEdu3elxBtmwriU9VeVRZVjAMcrSxbn4
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f26ae cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=7CQSdrXTAAAA:8 a=uStyBHIpbHNL_9ELBwMA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115735_551662_87523FC0 
X-CRM114-Status: GOOD (  26.78  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:28:35 +0000
Yeoreum Yun <yeoreum.yun@arm.com> wrote:

> Introduce FIRME attestation provider for retrieving an attestation
> token for host.
> 
> When a evidence-get is requested, firme attestation provider invokes
> the appropriate FIRME interfaces to query an attestation token.
> 
> The steps to retrieve an attestation token are as follows:
> 

?

Seems like some editing went a bit far here!

> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

A few really minor things inline.  Very much a drive by review.
I'll try and find time for a proper look at somepoint but don't wait for it!

J
> diff --git a/drivers/attestation/providers/firme.c b/drivers/attestation/providers/firme.c
> new file mode 100644
> index 0000000000000..b8de3e14aff5a
> --- /dev/null
> +++ b/drivers/attestation/providers/firme.c

> +
> +static int
> +firme_attestation_evidence_get(struct attestation_dev *att,
> +			       const struct attestation_evidence_request *request,
> +			       struct attestation_evidence_result *result)
> +{
> +	const struct attestation_evidence_object_request *object;
> +	struct attestation_evidence_object_result *produced;
> +	struct firme_attestation *firme_att = to_firme_attestation(att);
> +	void *token;
> +	size_t token_size;
> +	int ret;
> +
> +	if (request->objects_count != 1)
> +		return -EOPNOTSUPP;
> +
> +	object = &request->objects[0];
> +	produced = &result->objects[0];
> +
> +	token_size = object->supported_object->max_length;
> +	token = kvmalloc(token_size, GFP_KERNEL);
> +	if (!token)
> +		return -ENOMEM;
> +	if (object->supported_object == &firme_attestation_evidence_objects[0]) {
> +		ret = firme_get_platform_attestion_token(firme_att,
> +							 request->challenge,
> +							 request->challenge_length,
> +							 token, &token_size);
> +		if (!ret) {
> +			produced->format.vendor = true;
> +			produced->format.value = CTLV_ATTESTATION_FIRME_EVIDENCE_VENDOR_FORMAT_PLATFORM_ATTESTATION_TOKEN;
> +		}
> +	} else {
> +		ret = -EOPNOTSUPP;
> +	}
> +
> +	if (!ret)
> +		ret = attestation_evidence_write(object, token, token_size);
> +	if (!ret)
> +		produced->length = token_size;
> +	kvfree(token);

Consider using __free(kvfree) above and that allowing you to do returns on
error rather that that hard to follow if (!ret) approach.


> +
> +	return ret;
> +}

> +static int firme_attest_drv_probe(struct arm_smccc_device *sdev)
> +{
> +	int ret;
> +	u32 version;
> +	unsigned long feature;
> +	struct firme_shared_buf_info shbuf_info;
> +	u8 max_pat_pgcnt;
> +	size_t max_pat_size;
> +	struct firme_attestation *firme_att;
> +
> +	ret = firme_get_shared_buffer_info(&shbuf_info);
> +	if (ret)
> +		return ret;
> +
> +	ret = firme_get_version(FIRME_ATTEST_SERVICE_ID, &version);
> +	if (ret)
> +		return ret;
> +
> +	ret = firme_get_feature(FIRME_ATTEST_SERVICE_ID, 0x01, &feature);
> +	if (ret)
> +		return ret;
> +
> +	max_pat_pgcnt = FIELD_GET(FIRME_ATTEST_FEAT1_MAX_PAT_PG_CNT_MASK, feature);
> +	max_pat_size = (max_pat_pgcnt + 1) * shbuf_info.min_size;
> +	firme_attestation_evidence_objects[0].max_length = max_pat_size;
> +
> +	pr_info("FIRME attest service version %d.%d\n",
> +		FIRME_MAJOR_VERSION(version),
> +		FIRME_MINOR_VERSION(version));
> +	pr_info("Maximum PAT size: 0x%lx\n", max_pat_size);

Can this not all be obtained from the cltv interface?  Feels very noisy
given more likely to be useful at runtime than in the kernel log.

> +
> +	firme_att = attestation_alloc(&sdev->dev,
> +				      &firme_attestation_provider,
> +				      &ctlv_attestation_firme_family,
> +				      struct firme_attestation, att);
> +	if (IS_ERR(firme_att))
> +		return PTR_ERR(firme_att);
> +
> +	firme_att->version = version;
> +	firme_att->max_pat_size = max_pat_size;
> +
> +	ret = attestation_register(&firme_att->att);
> +	if (ret) {
> +		attestation_put(&firme_att->att);
> +		return ret;
> +	}
> +
> +	dev_set_drvdata(&sdev->dev, firme_att);
> +
> +	pr_info("FIRME attestation ctlvdev is registered\n");

That's noisy for something we should be able to trivially establish
given there will be a ctlvdev.  dbg level at most.

> +
> +	return 0;
> +}
> +
> +static void firme_attest_drv_remove(struct arm_smccc_device *sdev)
> +{
> +	struct firme_attestation *firme_att = dev_get_drvdata(&sdev->dev);
> +
> +	if (!firme_att)
> +		return;
> +
> +	attestation_unregister(&firme_att->att);
> +	attestation_put(&firme_att->att);
> +	dev_set_drvdata(&sdev->dev, NULL);
> +}
> +
> +static const struct arm_smccc_device_id firme_attest_id_table[] = {
> +	{ .func_id = FIRME_SERVICE_VERSION, },
> +	{ },

Trivial but no reason for that trailing comma. By definition nothing
ever comes after that.

> +};
> +MODULE_DEVICE_TABLE(arm_smccc, firme_attest_id_table);
> +
> +static struct arm_smccc_driver firme_attest_drv = {
> +	.name = KBUILD_MODNAME,
> +	.probe = firme_attest_drv_probe,
> +	.remove = firme_attest_drv_remove,
> +	.match = firme_attest_drv_match,
> +	.id_table = firme_attest_id_table,
> +};
> +module_arm_smccc_driver(firme_attest_drv);
> +
> +MODULE_DESCRIPTION("FIRME attestation provider");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("ATTESTATION");
> +MODULE_IMPORT_NS("CTLV");
> +MODULE_IMPORT_NS("FIRME");
> 


