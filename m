Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F89606A324
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RABlqT5d;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/y+J0uz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BvJ8b2Wf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=; b=RABlqT5dmJ7IbsnteZnnf96HbT
	Z8brt9b2yVg113NBMy7EFfa1bU5mo2jPk73crM4fBkYnLipfmhZ6+6T7gUvOODhPSqtq1efKjK6sM
	kcr7en5TA9lKzssD/2lrLDE36kuPUo3RlKhgybXHCTK8lIFbRsPw3ZdD5nGvOZf3XPfvhf0jozXUK
	ChzU9WIKEVwAlHvO+/2L8uySBRh1JKuwfgGSB0+fglTZZMy44sFQQpYAhVK+A52VHFam1QCe2WF1C
	rfcE9Jyf5d2YREBe0KCMML6//pIM5jfKGBPtlJ0qR2/U89giBpK6nZZfIpEheBkLXqgGgXwKsZPRv
	OjpD0wQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHU-0000000Flrr-3JyO;
	Thu, 24 Dec 2026 23:31:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHL-0000000Flpo-3Kyk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:27 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOM2kwk1827327
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pyIIhrvps4fe+pn5X9cLqx
	tkojA6eGzQLZCc4gnCyWs=; b=P/y+J0uzwnfXUsltWtywC7X00BG0JnRapWkfWQ
	aIJyivRQN//+s6j7L4WAW7+NDpLTGteeAL0x+76fB75+OBg3CHqUCk54KHUzCCUC
	pSro/ZdFUAC5EGLZmOBDZaFkpdJFHwX1fb0BO7F3f9gvz18ilpCNMIgkRuQ+gL59
	xwze8m1KqnvMZE1dz+HhvfgCY+xEDSTMJ7tE/k3d3Iqa3+7AMECah7A/wwmPABin
	qZOJfRx6kpS/LQRR1B2n3bBPFCqAWCirMl6ez2MYlZr3jQg7/rf9awvtvYCRUkvt
	XtbsvGkMmdzxDuGPH00wbMDQYoBWXPpPnMdFHk7zx3Q1iU4g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug83st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:22 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-924912a7277so68603306d6.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 15:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155082; x=1798759882; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
        b=BvJ8b2WfJ84eJVHcQRIJqY/ngaOG4zKnRKLnavc9cCbdwr7ua/4V9OTJUNkYOHNoLb
         ne2HM8wpQC78d3neKzL0OQkITH7+6WnzkctdJJO4pnSZ76AG4HSszLvXmi53EEiULbpf
         +dvXGa5IOkZ1DqEzZIUy0zOleSxu7yETPZM5awwFQgqVVUVtkSkJ1jNOmr/oOzzUzb1c
         NLmoF6uXLMgScFWCsUsa5on6HaHfa/TZ10TO2EnccaCbPYhUtMbAODRIy0qlTNXm9p50
         p4rLVUEurMgZXOAI9Sgp3YLDOf4K5o4t2f8n1zjzbQeYUYu6gXRxTgJqOTGh6lnRjpLh
         vwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155082; x=1798759882;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
        b=klJnW7O+3dFrnvIhhx712EYB80m747bwIvFz5J8TKxlUDVjkVxUv9doTDbs0jZvuwB
         ECWfIpWO8je4jHi2x96DC0ncD9w3f9hgP8Pg7hD58FRF4JzZjZ9cuL7GM10zAREI4/3J
         I5aTg3YAcBzWCArWr7QOIxLD5X+cmWixsKTY+/txr+FJtp2dMRwL75wC7emOL/ydHx29
         z9XPjt4o6tfK/jAIWngLMHikSVGk2x+UGFvGwcYQfP7doCxDyZs8Sktr4W1liEy0B/2i
         OyMSKZ4jTBcKmLRvwfXUVLeg6foPP2oSWv36V50AGQxAa8FmQJn26/fXL+i8K8K1nYxF
         y7zg==
X-Forwarded-Encrypted: i=1; AL+hErHdRmesv4o3Q+3w7/ESMF445Ay4RRHo+/iffBLJ20EL8773gvnaji5E71UcBt9LRnxghXtv4psaRwBwpY/YQgVB@lists.infradead.org
X-Gm-Message-State: AB4q+uGWNdqDEkYpOdQRMZqoq7jD02RCTdatZZmbCnQ5g5MyoAjaHzbQ
	lX9FUXjpJ2unABME/Ut/hIq1gDYLBMdJFZzkuhxM8bQCbViDCXT0TL3Zj5Bpe7D1Bgk7x3zl74N
	IEJZyCBC1mrNmVXARamg6bTUBkSHK1vf7uZeAvIKdWJ4DxNbqA7nUGh0/xtwJ13x6iM4mvyvJa4
	/0PQ==
X-Gm-Gg: AZFdTZcHiRYtrk0MVeh0AuFPiMfWTo28FMs5Rfa2h0BkYB+RQGC5xD50jpbvP7rYyZe
	2yBGNj50tQvWDPRkw1a+3y/MTtISsd0C8kxNrYGSM3k67IxCQ6q8Vgk+1vVcA3p80lX0W8DztJQ
	9DZZXhWdHUZiOWIPk09hd/7o4J7P+yovaCHoIDhJIWIIV+eX+lAfW8Gm53A9uk7oI5kN9fkL6Cw
	7DNOtYOYQU9u3CkiptyVddgvwQObApifcb6smUMpM0KAObJXN1JHCJFwg95l/K+2AvFRk3RtAam
	Hz7oQeVIOjh4rx5RnELZh0K7YJZMzAK5u8ZL9WEBkRqi/H6A3bs0WEVdDL4NtCFw43qhGR0Jb/s
	+MRr849dhAvUx6fvV0fgdKlKXngVMlTDNB8vEP2HSXwobFn1VOIv1c07f0vy789iZd2dMLMFiTb
	eZDobDDNCOG3z05n+P6xyGXDCPhCYG+/piaeAuMdxDPDbRkhny4a6JmhQ+VVYJy8pTwDc0ST1S
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id 6a1803df08f44-9265120ad84mr125604766d6.28.1798155081693;
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id 6a1803df08f44-9265120ad84mr125604246d6.28.1798155081135;
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] iommu/msm: fix multi-instance masters and the
 attach paths
Date: Fri, 25 Dec 2026 01:31:03 +0200
Message-Id: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADerLWsC/33Oy07DMBAF0F+JvMaVPX62K/4DsfBjTI1I09hJB
 Kry7zgJK4TYWLrS9Zn7IBVLxkou3YMUXHLNw60F8dSRcHW3N6Q5tkyAgWYGBE35k45h6Gnt+5l
 6Zc42aBW1PZP2516wFXbv5fXIdfbvGKYN+WkUHOd2aDpqxLuKtIl9ni6dkeCD8okHDlEGZ3VEE
 aVKQQhpjOVCQIxKkk2/5joN5Wsfv/AdO3YK9mvnwimjnkNyTBvLJD4PtZ7G2X1sh0/t2cEF/kW
 gIdwiiy5BtEL/gazr+g0rhCzVVAEAAA==
X-Change-ID: 20260723-fix-qcom-smmu-b5798c65d689
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4657;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BTMGrh+neUDCTxTctjJ8Lv2yLYDz/R+e2awTN8v8hzA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLas8/SeB5LrIZOTRJjwPU38fP8F9B+7t7UOrU
 XDDddr61z+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rPAAKCRCLPIo+Aiko
 1YfOB/4jjvXbJVkW/KHo+5cy1DZT270IpAogrKkSSmYsgklq2LGjKDmywlgJUho56xYbIILeMX2
 Tq73NXMlxhJHai12Ix6/GDp5tSqkbi5NY3uafEmB3HnTyxfjrheTHzR9Oq9X0TGfpJ/mI7qLXrX
 1hK6mT3s5tFmnIpFyjGEhw9qoEasXmA0uBwrL88V8GT2TTekju+dWXsUDZecAF6BV5BZ8w1W9JW
 7xxc9PhjEN5cS7ok4TiAAz9sgtzBIaujPQ+F8pg/gEewIZILVFOJdRNNNelb/Cd+fJok4bf7ZZZ
 t4bogPe46Ypfbgv0jSXH+iM6+totTYEg3x5r9Nd1ngOJQLiW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: kLn-gy5jrEh8FmBHxtXjaLFzC-pDrdtE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7UA8uwwEJlDq
 cEOaKCuanlSk97hQowmshbkz3Cs+YLOnmOI59TxeX09nDIK4PyCDWKPyknlL++cM8ZFY9idOLTG
 LxxAdo6z4skT+luivyabC1sm0K7shNeym5E85ddqo+ppWdKEo6D9edM1nZvWJwX1NlHtrfyCa36
 BtBxc1PI1dEy9fKuP9r6edL7rcV/XS5pFDcx6ACFZxfEzKhYat0kqMs6GeTNtvo57dR93i74Fbd
 IhRNWNy8/cxgS+vJc5t6I+JA2C8/vjlCdQ44h7t3r9oVqilPXtvEM+0W4wGyEeCylkpWKChIDKA
 OEXxVarfNlmj9fAOQBoz8k+N2pGpI7aQeAF+Y+Qlsx32uO4mGpMP0g44kZn118vJ67ZgOlHQFW6
 ThyjofaTpQD4uRGCXOmImACO+JqG1CBzZaMpDmKRuJs/XPwa9zbZNyXgeAvcibj1r91zhB/KuGU
 vOHpMLzdl4XCYtIE/Yg==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2dab4a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=tA7aZXjiAAAA:8 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8
 a=COk6AnOGAAAA:8 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8
 a=JfrnYn6hAAAA:8 a=ZWoMqLD1WEjetSJIrmAA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=FO4_E8m0qiDe52t0p3_H:22 a=kIIFJ0VLUOy1gFZzwZHL:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=TjNXssC_j7lpFel5tvFf:22 a=-BPWgnxRz2uhmvdm1NTO:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2lTe9NTu9dBz
 iFMoZ33hhVtPbEU026vNMm1tPnRPlL0JwtsPhEAGWrXQ3S7rMkWCzuY5oPoaQhSEjZOHqA+3bk0
 8Zlg0zNJl9JTjFOdUgal5jEPXC5WXDU=
X-Proofpoint-ORIG-GUID: kLn-gy5jrEh8FmBHxtXjaLFzC-pDrdtE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153123_953397_19C27AE3 
X-CRM114-Status: GOOD (  21.95  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On apq8064 (tested on the IFC6410 board) neither the GPU nor the display
controller comes up on current linux-next: the kernel takes a NULL
pointer dereference in insert_iommu_master() while the IOMMU core probes
the display controller, and once that is papered over it crashes freeing
the page tables from msm_iommu_identity_attach().

The MSM IOMMU driver does not handle a device that is attached to several
IOMMU instances, which is exactly how apq8064 describes both the GPU
(&gfx3d and &gfx3d1) and the display controller (&mdp_port0 and
&mdp_port1). It keyed the per-device bookkeeping off two mismatched
things, a per-IOMMU list and a per-device pointer, so only one of the
instances ever got programmed with the stream IDs. That had been merely
wrong for years, but it turned into a NULL dereference once the IOMMU
core started deferring probe per instance.

The page tables were also allocated through the client device on every
attach and freed on the first detach. On ARM32 the client's DMA ops may
map them through the very IOMMU they describe, and the arch code tears
those ops down in the opposite order from the one it set them up in, so
the free runs with the wrong ops installed.

Reviewing these turned up a handful of neighbouring defects in the same
paths: the master lookup reads past the end of an IOMMU that has no
client yet, a failed attach leaves the IOMMU clocks enabled, and probe
programs the IOMMU with its clocks only prepared. They are fixed here as
well, the lookup one ahead of the rest because the multi-instance
support depends on it.

The drm/msm half of the original series has landed as 140b13475302
("drm/msm: detach the ARM DMA mapping before attaching our own domain"),
and commit 9b35eaac1f08 ("iommu/msm: Use identity domain for GPU and
display") now starts both devices in the identity domain; neither makes
these fixes unnecessary.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- rebased on next-20261221, dropped the drm/msm patch, merged as
  140b13475302, and the msm-fix-crash prerequisite, merged as
  78f50aaf3d28
- new patch enabling the clocks around the probe-time register
  setup (Sashiko bot)
- dropped the Assisted-by trailers
- look the context master up by walking the IOMMU's ctx_list instead of
  taking the first entry, which read past the end of an IOMMU with no
  master and could only ever match one device per IOMMU (Sashiko bot)
- allocate the page tables once per domain and free them when the domain
  is freed, instead of on every attach and on the first detach (Sashiko
  bot)
- disable the IOMMU clocks and leave master->num alone when attaching a
  context bank fails (Sashiko bot)
- Link to v2: https://patch.msgid.link/20260730-fix-qcom-smmu-v2-0-18e0daf2d836@oss.qualcomm.com

Changes in v2:
- dropped dev_warn -> dev_dbg chunk (Konrad)
- rewrote second patch to use correct device inside msm_iommu unmapping
  (Robin)
- Link to v1: https://patch.msgid.link/20260730-fix-qcom-smmu-v1-0-b12fa067804e@oss.qualcomm.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Joerg Roedel <jroedel@suse.de>
To: Sricharan Ramabadhran <quic_srichara@quicinc.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org

---
Dmitry Baryshkov (6):
      iommu/msm: look up the context master that belongs to the device
      iommu/msm: track a context master per device and IOMMU
      iommu/msm: use the IOMMU device for page table allocation
      iommu/msm: tie the page table lifetime to the domain
      iommu/msm: unwind the attach path when programming a context fails
      iommu/msm: enable the clocks while probe programs the IOMMU

 drivers/iommu/msm_iommu.c | 181 ++++++++++++++++++++++++++++++----------------
 1 file changed, 119 insertions(+), 62 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260723-fix-qcom-smmu-b5798c65d689

Best regards,
--  
With best wishes
Dmitry


