Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82AA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 05:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CW0tqmMu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n9I8xdZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PapdOwIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=; b=CW0tqmMuzff1lGoZ65inAADBSE
	R1PD4PHBNEXi1QWdJSvXrsMGYX9WoxwzDvISIITLbAPCC6o3K82BUgsmJFyGbRXvKNs/s1zrUDtnh
	X7Lw9BD3HO7+20CdwxZF/qizxnP9CIUh/oAViOocD0OH4NbJs6soIxSwDcNBaNg0HbyNwVDZIrKiq
	mo7WtrUe/rt+8hPhNwMaHMzYyFwcFKpo6Ee0LkmkOChqPoDQnUGmJKyaTF4rOyNWql9mZk2Oti52d
	wIPVXYOEJf+YurnC811lGOuRDlVj5nbj3MtlfsETBmPUSxY0XevPqp+3meRx9+Mu8YYlHBhHclh1G
	c+tq5arA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgXo-00000000TB2-2w5V;
	Sun, 27 Dec 2026 05:11:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgXm-00000000TAe-0JJD
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 05:11:43 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RdAB138929
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:11:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eJhVEiy/ynP2+AW+sGPW9sCa
	yrZdoK3Ye6EgbZTiCEU=; b=n9I8xdZ1gFYARLN5a/4ENOs9Q4+AIuTwHV+7oGbI
	c3tCf6a86pp8vAaR9hS/YonYfSTG3/tRA+JJeSSaKHICQdIVd2Ae3mkUon9bAcLc
	QQSpv+cMVugMuKax58K2nKQ2LM6rE0DXC8G0RZGGFOcheG6nZ58Mza6KKRGT3Cl9
	nsdpOwqx1Rm6DuEsZWLsRSC+bIQmJgPDHvekMontJiI8FRPRVUTxjIfB+yKxkRXM
	99eI2touFNHu7ZcV3zCgNqEBLfEE4v81/QNuFEX/zPlYBfMDJNT+fI4piBomXwCk
	/EVd1DHoVVkn9aPR3h82rgb3e0oC81i5JNrEBL8jCPavIg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a0wx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:11:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so877541985a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 21:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348299; x=1798953099; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=PapdOwIgNG7LVgrrdf2oOXYOswRtmFP+X8iW1OA1QOPYXHhs/wGW8mjMjOY67GRtZf
         tgx+k/SYugQ2gyTjM/NZx8/IrjrpiXJtzBBOrc8pQiWswkphyqvdgE6K//4Ejkcs0ylj
         +B4lXFV1nKOmFlIJr3Q2sE0Q9dbS/QzOXkpZYdV3VRANlyq3p5ixIdvubDmcnjgSM6PH
         MDeZEaCUEjD9mc27QpFLYbPyNBxCq7t4+l3+77KOHn8MUgypl9nOHYvpRhTlSgNdPijt
         UxC4Yxi5gBaEOPYWfQc3JAeS2rx0O1fkYpQ9YOBhcpt9Eg7f9qagzSW85A/Zv/RVxCzP
         eMbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348299; x=1798953099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJhVEiy/ynP2+AW+sGPW9sCayrZdoK3Ye6EgbZTiCEU=;
        b=IKn+el48lUuURTSuRoLiSLVjhTkAGBMavMxxivbZRUawbqmLjR9kS6zDM5XTVSeYy9
         nQcaVC+X6H0sUx+mEyvcrwiPbQy8/0gGzvp0M8yeWhZ+97LcZPYCO/1jkDkekwOljQAP
         uxZxzeCLTBkCfv1oUs4maDc5mfWDzOWdadA8b8FD6Y3VLanhgKkYHhzfPDT0kIeQ/eoI
         bcNfYB6uiJHLRuuHyp6llHUvtCO9yP3ElHHmOp7JkfZXOORtPXkE+pb88sBH0G4blRz5
         1FWtOWWpny/CDrYLDXY+okyRzmL0H3N2/dn5nRKEdZkJWmVYjXIl7PP+CosUnFCVyj0n
         1baQ==
X-Forwarded-Encrypted: i=1; AL+hErEghxQWubjuzi3NZBi57VpghqHo2YQRNFcNIkUcfND2+iNKVoh+13uZjAt1yootap+PLFqgSKNayXDGpSCXo8mB@lists.infradead.org
X-Gm-Message-State: AB4q+uFus2Knh2n39mdltmBue9SxEB4RetttibYANg14gf2BkMEu+Qof
	MTd7aPK0it6e6jPmpjWZ+Y2BLynaOgWjtmCfNCv9TVKiwTW3meCSZHovhUETgufz7T11SvMHt22
	dPPDdrD9hjCycxjiQsexolPU1Zy9DG/VN1M4BcOLI7iaTwxLzXbBaTMfrd8y3xSCByTyIGlVDkm
	e+Vw==
X-Gm-Gg: AZFdTZeN3JSGTltuv0xag/Am9BHsT4pOqxCDgiMrrTuupsmC/nxXO9XbYW9TixQ4UXV
	xaKq0yaLIBCy5FxhPsTrnZrmJRFW6J/KTslYfnxzdhzFUA5rXhOwzSLEo2hDF9btR6VUKgx99ng
	hJ3YO8PkQXODXlrWmLbHH5tKVLF0eYMcdqG69/UabJBo1IuPR1mCrmlXmBS0q4whGXxYQLP8pan
	7dOoglw01raSK6ydL931oYgUmd8kZXEDdszkg+NG7M/5du0ViI6jpq7fMsycxNDAgzbJn1gjjz9
	UhL8r0L8YUZ758CMoRDE1ff5BWVFTd1l+toQSscvh/p75ElkvapN98Lwn6xUGe6t+YZDMyv6Ej6
	CPILMdQTiOT1V9YhWJit01IsczHW5l4H3sBw3nu4MW4IQiwAHORu1UDiMPXrGSl7D2dhM9XxfwB
	7SDfMLOgDkyeJUdlAjfPkH8F1/0FrU7bd7PnI6awXRTZ2xtT5mStQ2n6qe14+nRomSraV+ymWu
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009966485a.59.1798348299387;
        Sat, 26 Dec 2026 21:11:39 -0800 (PST)
X-Received: by 2002:a05:620a:31aa:b0:954:c91f:cf79 with SMTP id af79cd13be357-9562c5cfb67mr3009964585a.59.1798348298974;
        Sat, 26 Dec 2026 21:11:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm56596361fa.7.2026.12.26.21.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:11:37 -0800 (PST)
Date: Sun, 27 Dec 2026 07:11:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <4hqantpgcnjsv6tptwn7vb32mcibtwzrk5mpcbmc66pimpbct6@loeiym25rd6c>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
 <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: LrFD9BaXJ-tOmGucvLtEbik3_3t-nSwq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfXzTVppzOdhtKV
 Xkt9dBzi7GzD6kOMPE3hk220/w1xye5joxWYt4UxD+XXCKFnFSldtMga919RXDvDGZ0p1Ym5C9j
 cOYADp4KvWRkGEWlbjz02NNrQPFKyyI=
X-Proofpoint-GUID: LrFD9BaXJ-tOmGucvLtEbik3_3t-nSwq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX4MwPSpv88Ajz
 MFDmIpkMkQseXU6DKIc1AUBf1Le3zWliP1Sz9LaPKIlAgmnET/h+LO1jHD5iRLTZyy/83rnX3gU
 +P/OiXZxMrpmuP2yan9K/2Es9ooFyBnASwJ5CGc3ooh713DuWDJDbq+QobuPQ5IjIAtU39eXtkg
 yb2dIIaEFN0FFCd1VhtNO0bjulkrgJJCai6h2uASMoFZ7dUGOotZ29mJRTTG2kRRkgybmEHlq0n
 EeZuiJdw4Br5qEMT77F9HtbiwpmK3F5IDlkf6xSzVAh1mmGfqOgDE9fUxm6gj3A6R8InAahlZGq
 cNKDa7oXCQLbCR9pqYIZm2+ga5EwAwojTRF4TE1IeWi0qWugBwkC9qY2FHceFuRpgupqlBYtQwG
 /Nt2NS3tWXriBSowCxbwKGJVGqg/HA1g/41nfRd9BExhAv8tKsG9lU9rWg1GG50jXxNPMmahBD0
 ERNePfPhMoyDOUe0qcw==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b309e0c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=TL1GLHH55Wk3j6ugho0A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_211142_234874_D63522A7 
X-CRM114-Status: GOOD (  27.28  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:04:17AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> > from address bits 32-33, like the other DSPs, but unlike them it doesn't
> > strip those bits from the address it emits. The fastrpc driver maps the
> > session buffers below 4G and hands them to the DSP with the session ID
> > in bits 32 and up, so the SMMU looks them up at an address that has no
> > mapping, and every access from a translated SLPI session faults.
> > 
> > Give the domains of those streams an IOVA offset matching the bits the
> > SLPI leaves in place, and apply it whenever the page tables are used.
> > The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> > the addresses the SLPI actually emits.
> > 
> > SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> > the plain SMMU-500 data.
> > 
> > Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Sashiko has some easy-to-fix comments
> 
> [...]
> 
> > +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)
> 
> qcom_smmu_slpi_iova_offset, or something like that, maybe?

ack

> 
> 
> > +{
> > +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> > +	u16 sid;
> > +
> > +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> > +		return 0;
> > +
> > +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> > +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> > +		return 0;
> 
> This may kaboom if someone wants to boot without Gunyah, the firmware
> SID ends in 0.. one way to fix that would be:

But with SID ending in 0 the shifted address would be equal to the
passed address.

> 
> if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)
> 
> but that reads like quite some spaghetti..
> 
> Konrad

-- 
With best wishes
Dmitry

