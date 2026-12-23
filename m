Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82640606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wmg8Sbwk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BAHwoDil;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BRa4L+s3;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5+4nmXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=wmg8SbwkNhUl6c
	TM3A2sRAnbNEXKIhBxv2rSN6qXmPDU8GgHX/8GqvAMFCgHFusr3exZXnmDN68bBBSEWOaypWau+d7
	+UlUth66FBWJ8RnRU4VoK6NSSkT0PmXSzPyW5kYR3IUyuqskU5zhKWW+Ksj60Y3fcotX4q9asH1vD
	Ymm8RElmo1T/O5DzRzlQ6iKuQcaigezu47mDN0R0gh2hXXA8xhJpawQldYg+Du1okF+AqpOvoVc+8
	dspCWTAW1yvXr3pEBuZV44CapWj7S2oISeCcN2nXDXXdrgpkOUDwfEikEHjR6eUoshGMLG/EH2SUz
	D6Zuhvq4hiHHoCCA2D7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA4G-0000000Bpw2-46qa;
	Wed, 23 Dec 2026 00:18:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3u-0000000Bpfb-2QgR
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 00:18:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=BAHwoDilfIrjiu9klO4qkdjlru
	VYXtdGgx1hNkk1Hl3/MCM2z0jR7PL4js3OOZ+Y32YdFXA/qvRKbbxw1kAwcWh7rqLDtuwYcKu2ssZ
	ELbP5nP1ywmL1h5mDy+DYm7k1FS4Yu7qIEXZ3MShE7dwj8Nd5VYPi+PNBMToDFifsre7Un+V3iUw7
	+dASemc1ChgHAN/AnIr2yRc1YJpIc6+vddm4NyHvrbD7vyoh0Fv2Gp0j9qySA0/g/UnmL8hG0HEhO
	6VClhkrJ5KlKTzGIeetUrWL/gUfkOWVReaFD3BWNHmnosAVdrv1gv53SoX+Eb0iSpAaj1JG4zPVl7
	VyVUL86w==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3l-0000000BlKs-1ozv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:32 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaLLg1309100
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=; b=BRa4L+s3kQVIUpeX
	NX7yCG3iJKEig7/T4h9jzG0Aju/tqhtAKqUs1a+ipIqXdOI7YKrySf4DrtDJ38Am
	DtZNpGrpShtpq47+CwuB/guefnXLA201V8IKxzys0aaY8RngpoXDxI/T4DywDSU6
	DFDFSmjEe8GPSm965qowwmfSQb5LmokWdhcgbWCu70v2t+/iT2zmNLx6kvv/f9Tz
	eLAsn37T5nMzUxXRYnIsnG2Hb8QJ1HUlEiVmHtMB3DRSsbQLgQKcgx53xOBZzBZo
	pvBoMT5HCCJuzIT/adBFgXU2WCOB+A/fD0h8VPuqTrs5CBpsLh+tmf6aaBABhFXH
	meK9fw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tkfju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9525571f5ccso318372585a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985095; x=1798589895; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=Z5+4nmXFXgDKuF7TRM3B9fh5BWnEpmmu70Nm9qkZnPjSEVv3PRr6/9jK9x1rfmCil7
         KD8hYBDwYwH9ZU0oItDOVAJw1KRCda3kIl/zIEGs4CfJGTa436ASDqR7JNWdkQDVuhDQ
         YvilWBxVoWW9LkOcwdZQnPZSKTUV3HmR0+gdPwEJN0l+pk0lcvTaKeJupEtbDmwSz9oh
         ogNpTcJQmAFMXdel3rVCCVliLi6DMYFH4XLDn43p3COwWzV6rJgFzcy+/73rIQFyEsQA
         V5uw6Q93jzdamVvvrrJos/IoMs5qVWmBrpctyDSyuRqfyo2mpG1R/o+7HpMmnoONZxjA
         DTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985095; x=1798589895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZVoHd89hjBwc52FQ06LqMc7l/49asUmfqsvlEwh1SHA=;
        b=KBSfKRialg4yyGuDeKUnSrHG1DYsiLQjAgex6YSovmtYKccTvcvK/OOryI+fbr7Tu1
         8EszQHTAhYxmP0L6uXLpNw2XCvg32x70Vjfa3ZydT08jkoD0Nnt7ug9s5LwXRDJZKlOz
         ARXfOX+w64DXvVY/xDDiGr5J4pwagXp78mhSlLGDuthhlrr5iq7N30NkNNHtlbiTgS2l
         SpRVaSzETUXncQEsD2WUrhVUcgE26hWCxZ9frR+Rd4k2P7uYZZ47To+zLanljV0Dx5kQ
         RaLqNxDxx2ccgaFrwvA98rK8q8XXU1jxAMxENyx1lsQLiimE/c/9L0wUZNfD9yQ0/sRG
         iRNw==
X-Forwarded-Encrypted: i=1; AL+hErHI7zPeExe4Rh02ChXmNOVtE7JMdVKww/Mr4dIZAj9La8eSedBAc6aWFnFRTR/9jqOpZcsQ3gxzbaUA4We7G5w2@lists.infradead.org
X-Gm-Message-State: AB4q+uFQ31gjSojBXCpvMpC4U9WZjDkZ3BdypLQF7g3V1tVZJF0pEFtq
	bzef2qrmpY1kVEAfBn3bEwyArkR2NNeB6rhvvKIIHEVm5Kfc6v7z8peFRoVYxhCeGGnP7qK702k
	bzRVY9p4mrscquwByvfFt4yr4RCw4Z9BSOuxGfjYmWgJLAWShytLXz73hOxUXS3DmghZvgNBOzZ
	FHLg==
X-Gm-Gg: AZFdTZeiBshA2ScpV38X5zx0AGlsvMlWHs/kYjA0oYqhWcBavpCiboa1N5n91Yat17n
	+ap33wCk1dYswIDcFOcEbSl7Di0NwYZjU6koDI3XmBPEjhLO8wwDN2bisbbKhCvsp9+plU9Cy/k
	4XgR4nGh1sPbYVfjquvvYx3MxU4AMjAKQ8URZ9R3d5nf6WDUF26R1yKg2l+4qOMbyhPFUgZYJs3
	WG11bOAwlbPSzPX9JQ3i1+XuEwS9NXE9Vfi1YxWUEwQCE26ejVWxJnpgGxlUcV4jA/E+PpBp7Bh
	twn4oAUD3UKoLMY4orzdEF9W0T4qxjfr2h+6HkQKFC7LFyMFaK3ic0C9HZSTMFuqOjXgP6CErAB
	7nMDMtv2aa33UcR2EN2F60vL8nparZOft7q2fyuOPbI9WagR/sSLjahL456epfW+b4222awfJIX
	IyjS2KIbkPVhCNkWwkmm1hAtwl+GeyHAP2bWt+ZOPiyacS5oNkUK88my270KrUSqNugbORRu6I
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724402185a.61.1797985094740;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
X-Received: by 2002:a05:620a:371a:b0:952:cfc4:e527 with SMTP id af79cd13be357-9562b937556mr724398785a.61.1797985094283;
        Tue, 22 Dec 2026 16:18:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:09 +0200
Subject: [PATCH v3 15/19] iommu/qcom: program BFP (prefetch) settings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-15-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mtqBXV3p/lfjkpsYPpPNzfOWiBDjNWJMSElUgDOjeJg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFia5BM4Y9ZF2BkPl0dqQamKmA1QWHutZEr
 w1neq33W2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1RkUB/4lgnAzMyei7GAHQqTChVGHAZtUvVh5mA1DDgNdHZ29kpWdKJu9OAGthsZvdpNik7EPA/o
 g7Nxva5+xaCUhZEjRNTl9bCaAgG+x/Y23I2RjzJ1pwXyc+bZM/6bfaMOkEKEobB8llWSVUU85Vl
 O2gYrEN8L9F/KaufS7EV+6DqN8lsSTwdZxwPcWsdWEaf4Y5sxONxugCYkQE8tjmj/e3vhhWXVGF
 tjIomNbYzCpSejZofPw/tbzYFxMr3P8gALx+sDLfi0xjUq+uZr8n05UADT/Gk4IxUix/NIUFVSx
 CY0KvWoKy9yFsskoKnpKMK/FVvdgurZKt1bOUQQ3E4haD3mO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6MCd9U2tUqwR
 Wa73R7i7MqB0v9eEuQBGNO50xKV9+wzM2nBuOtRRNFD5UN6kRL2/khM0lZMFDunjnE8mflg2Iu2
 xFHLvFo1EkuJ4gjcSC3jcq0KgBe4Esg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX74zNNK8IB8bt
 mwpMPFmSIeUL9DjFDEL95mV+h+VuJe5o9o2NTk1Bgu/Ia0rSadYz1T7R8bsyI6/E1GVRZW0Zsul
 WdTiI0jkKf6zknVqhOUdtxafgPpRsn+XuBjjCUvD5qpNZYvfLbzIIrVZJN3Mqp2Ph5zJ4Ep3tcp
 CumxaROxHYey/EtNHVzAG+RmkxAuQ+wbiafjByhX4bC6xr6waWVnZ0Q15DOr3CO/BUNVV2ZU8XI
 Q1jmOsROZrzy4xsREGFc9r4dXXyOVaptjtasRPcTkhPGNeF26aP6bgae5cU4UaM+kI121w+dTSJ
 B8J4NkqYT1ufxuD+9vdXbJM829oVeUajGT1+zppBMkQrHYyq5tQOzwJQdf3XR2MBSBI5LUciq7+
 YSSH5cPsBqtdLGXHNlvcci2j9Wcic+o5NXWsJVYVHEgUKm3ve6VmQwTZkFGoT1xOMuwEIAZYAvc
 GfuqWVDoFJA+bBnyY8g==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2b1347 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EvwcIIbpTKIbZiPouOIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: RzG3uczPqZVg8fTnSOj6uHGebRxBwZno
X-Proofpoint-ORIG-GUID: RzG3uczPqZVg8fTnSOj6uHGebRxBwZno
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_001830_522698_7E1C5185 
X-CRM114-Status: GOOD (  19.49  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSM8974 QSMMU instances require additional programming of the prefetch
settings in the instance-specific space, with the tables being specific
to a particular instance (rather than the SoC). Implement support for
programming BFB tables.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 011d9ce408aa..09742d3e3afc 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,11 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+struct qcom_iommu_bfb_reg {
+	u32			 offset;
+	u32			 value;
+};
+
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
@@ -63,6 +68,8 @@ struct qcom_iommu_cfg {
 	bool				 halt;
 	/* faulting transactions must terminate rather than stall */
 	bool				 no_stall;
+	const struct qcom_iommu_bfb_reg	*bfb;
+	unsigned int			 num_bfb;
 };
 
 struct qcom_iommu_dev {
@@ -274,6 +281,25 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_bfb_setup(struct qcom_iommu_dev *qcom_iommu)
+{
+	const struct qcom_iommu_cfg *cfg = qcom_iommu->cfg;
+	unsigned int i;
+
+	if (!cfg)
+		return;
+
+	/* The BFB registers sit in the implementation-defined space */
+	for (i = 0; i < cfg->num_bfb; i++) {
+		if (WARN_ON_ONCE(cfg->bfb[i].offset >= SZ_4K))
+			continue;
+
+		writel_relaxed(cfg->bfb[i].value,
+			       qcom_iommu->global_base + QCOM_IOMMU_IMPL_DEF +
+			       cfg->bfb[i].offset);
+	}
+}
+
 /*
  * Halting the micro-MMU quiesces the translation front-end: it stops new
  * client transactions being accepted and waits for the outstanding ones to
@@ -1109,6 +1135,8 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 		}
 	}
 
+	qcom_iommu_bfb_setup(qcom_iommu);
+
 	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
 		/* Restore context banks lost over power collapse */
 		mutex_lock(&qcom_iommu->cb_lock);

-- 
2.47.3


