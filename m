Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC4D606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJ4B4SaZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Is287UKL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHDnp9q3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=; b=mJ4B4SaZKO+CJk
	8JS7wMOZxfumfSDojXN45LRj/PEhJBX5VeHOcRB626r72ZSzMGatBG7vOKD8uDPxGLGsSN0+DFRTO
	IGuzgabsmgpGgJNpuuk8Qq5GbhhecV+jrFCiG/wWKmu9pEYA/kW3lOlMcoZEHlOQdrjOHjNsGhlcF
	csmtTzM1cxDkwt5v5Y2S48D3+kU88NcuzLNY5+vT3Yd8jftNfbNb/YFTqeDjlruJcCHrcUu8u8emO
	J6gtA0I5E71vzSwMG3xapCA32VId+HgMm3hQSyqk+H0weP8Onw9Ueu6Hrv1/nIsnWvmlh6BSabZyO
	yHBvVVLpMVSaRlxExMrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1VA-0000000AEBY-2bzP;
	Tue, 08 Dec 2026 20:09:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Up-0000000AE5N-3BR0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:09:09 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqNPB2997708
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 20:09:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IVkK/oBvmh6
	wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=; b=Is287UKLe57oiNqd6CeovTpCmFp
	1f+tzzW5apcIVADkZNKOHVCS08V0d7CmeH+7QwLQjI2FXCg2Jdqqzqhq+K36eOve
	wRpdhgPtl6GqPR4aOS6yoKlvaPXinQwPkmdugcrGPRyklIrf/xKXodOHDWyFuuqN
	VpO/L8bCjt3zpgO+r8tb2nnKCwl/TcMsLvvDOjXmbqWr1FOJ5hicHYuBMLJqU8wL
	+CQmxqqHwLwjRjvG+BAd0N3be1ZQBDu9YiEQeXJm9eJjjh9yL8mwX1o+odPBFSqU
	dx7IPxFGJzCGUWluXoJg8f0ydA11md2vrtllq8hOUFnrskVy4tAW4H583Gw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpawst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 20:09:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so132089a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 12:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760546; x=1797365346; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=YHDnp9q3wXSZqx8Wc0RpiZ4xZbq1MAN56a0iqOjVcB39CRVC9JSZV0mrCgVNoVsDAf
         gKPizqjbFq3UHvVKDa0cjFtVy4hkp99C9na/h5DnP/atdc5MLojDvzVf8Uuy4SycAKae
         GdRStEgGj1gjTF0R1Pb+UyDVPF7rMzMLoAfmWHkceEUqX+8dgkpO/E+xWl4acF6XrzV2
         +0lpUtJMrI7GHsDtV0oXK1az/85h+f7hxYv2blP4cRN30TOAziDVhWN2ahfvI7rEyHtp
         Qi743IQw963Tjg4+AJUSgpZUiwKVV2boRwqC2wyo5L+ogC3mjGj2aNtjBbsoJ7YMOBGr
         fZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760546; x=1797365346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVkK/oBvmh6wEcCMAWzgcMfbUVCrAjz2pW/JJNyR7Pc=;
        b=fFzI3CgiYjh41SajxFvduhr8vCMumZN65fOmGaPvRvbm02geIjk0s5WFrn6LgUYivd
         eLwlAkVKvH9qyF1Bx96wrssuRHyxPLQQlCmMOHaJsDt/AaTSnRTjVHQb+7BaZEeTynlX
         fxtpgYvdCfvWVj8/9Tf5Gf/ehybCklBZAO7WXXldQBfsqzgQc1O0ypmJfNOKlv6wg/iS
         x6Q25oBmp2mxd0gN4qSu7QTKDbIOOdRMvw7duJB2OrYmK46H0PfBG3ZWt+vR31+gK++r
         UyRCdXbwYn+9KuqZtShJttftaGwq9qeHgKGYxHE/MlGLlQnVSVDNwQutpRAzN3irT3G3
         vAOA==
X-Forwarded-Encrypted: i=1; AL+hErH+4FE1+zkdOb/iWJKpkVUbCNfRyjCeq6M1YwJenT/VOduykmcKhGH6xG3HBqK3PZcyWeIAkOqukDnkQrH66gMs@lists.infradead.org
X-Gm-Message-State: AB4q+uGr559LGZuGAJmKZeBveup9Q33M9Oyy3umLzVRgHmNQ2bhDvRAY
	nhQh5Emypo7oUGtDlkMvBy6vc8+ytKXK5J6MP+zIk4RHH0O6KWOEvrzCFBL0L2tNuqKLDhoDlNo
	3UVkRhlrY2f0sFdH54zkZ0ikT+vBkjTeDNAII88Pc2OmHoyeAfEftKxjAcyHlSJN+w0S2lY9arh
	NsKA==
X-Gm-Gg: AZFdTZdPoj60Z70TZ6KYPM1jQVDvjgjgNAkO+EmHMZcyTe4/B7wNDtQBWMiHP1kycl4
	EZ8WT4gR3vTdHGe02bTWu6v+tkYkteA7lZSWFvgIEEcSwuu5L1v7txzMaQMdW6zTBy+/msyvwxy
	0Ipf04ASfMgqc6ZLeQXsmlKJTv7LgfgqsrymuJ0F3A8scs2Jt1S59s/PdRTSlYjMgTpSR0I2OTa
	1YvmeuY36urO/PdPGD6VxDz6InDYkLkRsSvSg6y9KsiIPFRS1NMDGqNfUjzjN0RevYBFtwfqHG+
	v/IjucKZPOklDcTdwoSkHV6pbx5SWNGdEUEKXUfc56g0Z6YaESoXXJ65FBjvs1Ajxj9f7Nk/Z4b
	IsJ4X9RF2K9JpIxf/TwabG/vmqKp2cJpfUZ4N1NviGNgOXA4Ux1rC0pNULPnSroFKKNMXKqqUhq
	psi/2zFoOIVCTSGdpi+Cb7597XbmXsziuQkUc2UtyR0+kfZ6Ul6nwpFYS6
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684127a91.65.1796760545881;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr684101a91.65.1796760545402;
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm5773890a91.14.2026.12.08.12.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:09:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  9 Dec 2026 01:38:58 +0530
Message-ID: <20261208200858.938271-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630530189.127483.6907180105246851634.b4-reply@b4>
References: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com> <179630530189.127483.6907180105246851634.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX0gHcLS7MTeji
 mrrPFPMTrC0XEiD8UqGWz+1LY6nW4okDjYn+DmW+JOeXrpgW0gDjRA8x7zHIGspiJxsQdxVh3Ix
 0rIFt0mDn5opP2+nyIidpjl5TOwBr7I=
X-Proofpoint-GUID: IllNr2Mq6Dc1wHS6_rwoYEK5LBTe5BEI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX0vSA4FU5B55C
 WMJ9U8hXlcoTSDoIGuXS/Fi64n6i5NfX9kuULwa6mHgskcpw91vM3GTIlHUTtI67CRelOi84lg5
 9z9Vb6FtwZZMDKUW6/iH7ls1pjJTHh3rtQx3x5InGdJmEMd3DSZADRnLhvuoOkEeReHQ7NQJOtd
 czHPjHZPdCmur8ag9aZWrYEO5bEWAfOQ9wrFZTBdU5D+ovRmqgVCScOtPpXNX27pDmSvcfanwNY
 3tTKdhSiZ9WcgWnXqBXuSqYoLderXnsUyVPOi0XgDsfekUM+DYNalKWeF2tUPUEgx2u9HzJjBtd
 OplwIkwC3sndMyZ32kp2uo6fHJCaRsOG14RPsBXevhXUpDlmmvUDgPie2JPxzE/643RvyoeH78X
 HFDlz8smumCLvqhSICyEEvEFL+0bNsHOETebvZ4ihfKOio1wFSv4aHjdgJ+3szLqTdt8aa07Lmz
 A1RlXRE4TjI1NK6o+Ww==
X-Proofpoint-ORIG-GUID: IllNr2Mq6Dc1wHS6_rwoYEK5LBTe5BEI
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b1863e2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_120907_827790_FC7BCDE8 
X-CRM114-Status: GOOD (  14.03  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:41:41PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 18:09 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Please slow down and get at least one thing right...

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu

