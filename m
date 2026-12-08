Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92064606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wjjnm74g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuHukgJb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PV3Uc0bt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=; b=wjjnm74gh2wxQbbtZr9bl/DIO7
	JEqiYJVdXBmhFUorOg1YPIJu/JK/Mps6VHMkFRBgc8NUif2QMuYrMnGN0aEkDovvqmzccSA/JH3Lq
	XzC1CQwbwc7jCMBglkfkBd5p8FLr2x9VCqfqF8ocEoQlaaHZlEVRy6fh6b1f9PQHRZ1ONa1W5b5gE
	8rMw9xIeh9dPC+HUwnBWUahnw12NCRj70cmguXqrom+NLUKLg7I6EGyiqkn1mC3RcaCCfcETKxjpC
	vPX9d4ucFPhaiYMhMC9Md0r5ZpQOipy06faWwWsckptUlr2cxkQ9GsaQOfREn6/W5KFN0jrSxA8dS
	GrLIG5fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasE3-00000008jiz-0bTT;
	Tue, 08 Dec 2026 10:15:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasE0-00000008jiR-3H65
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:15:10 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8644h44098315
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 10:15:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CZlOCy06lJzoXJr2NGzM3u
	TZufQ6nUn9f98ZoI1RIXo=; b=JuHukgJbesSWGi0xrd53cHbxSq8pCFl+K5is0a
	oB9RuC8x/gG8guzdqxIwD52aM3aGVMPALnzkxNoReyr5aGackM2//UY72vYkJt9t
	Vgf/9LLAlA8Nl6gWaCutsLLd7aq1lc3RQzTJbkuPlu6AANsV/yvFQXzyqjJtKunb
	PPSlwj1D/4r1MTBChdpK5X64f7JN3/zZPRWEif/DYVCARhRuIFA6FXe1/6z9sdt1
	n1nKSpeg6Ioa3RxriQU+5dVdurl5YGK06FjvRydaHeShBdLvcOG7qlnmg4PO3u0L
	VYY6tx15dl1zk0VZs9lLA2UHA6bIGef6g3y+FmeHRvsZ6IRg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjeyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:15:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so138476885a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724907; x=1797329707; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=;
        b=PV3Uc0btN3kBEEPNNz0M7P5cBf+THjCXsld7hC2uAE7DIpLO0IAXdvwvjPSEkQ3uvP
         S2C/EowNevfJFb2PZZAz1CPIOfqFJzPddhdSc3uMJThmCnm5/BP0WaTEBPK6b0T1bauH
         JoTsWI0sXxg1BDnFIOte55f38TUNaB8/omkND2V9icGcpQcX3YA+5DHGE5AXutC7mnI4
         xEnINZWBDuEOGLf8AaaCXQRHoyoHITjM3mv8EahizUCrIbArKzsCmIjPw0+w4XMSN99/
         uLEjJA4iXgPmgvgxoPpcS6nsCJdE5gM4BClb1pDPhrPyZmm7B1GC6b1jHYWqlcriRirj
         2bBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724907; x=1797329707;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CZlOCy06lJzoXJr2NGzM3uTZufQ6nUn9f98ZoI1RIXo=;
        b=i5BdVL0gLGQIEGMK1dshyszhqdQgkgUxGEaMwJg960ei3wBYUD0LS0GlxeKjeWic0D
         xEiXqK6SBtNpYvgcoP6Fhs5xcgh4Z3FIgcPhQaM4/6ck99OBiLuTy83A2iszfet/ilCT
         Z2EqMaqlkmvoqQhOk8kMZ/DLDbnt5beAdHewvRPYXED92x1ZPCAyXNQz3VVn8GTAAT++
         gqg0b69imMplsvUpJEmdfTO1G1WaR2lioN0l7TVrM6EwS31yGgbpZh4UhpWYn++z33FH
         RqQ9Kbfg2c3BjM8oOjeSnD+lPdbswess77skVa2lY4q5IOmBRcIUz2qQSLHYAPmSlGth
         g42Q==
X-Forwarded-Encrypted: i=1; AL+hErHKsVQkvE4Trw4McjghxgWD2TI5aOR7oTSTMEpAohN6fkS0aDWeGpk6PrDsOVM2NzTpg+i6swFnLxciJpQgWE35@lists.infradead.org
X-Gm-Message-State: APuU4Z8Z7SduOLniAdDrPWK0OspPI1Y3uzeR9vIlWSXK/huY8xMjsSvV
	1cROfalnbsIgClypcxkbKklJzwiRx0K+E0eWD1k4ezVhAGqvCNUNmIYGGpxErhZ1Jehd9R+jF+y
	OqPCsnLYwWfYdVHneDEXikatzdHZSIrrvNbuQjL5mohU5sCq6VigTzvpw8+IYPmsBMBLYkbOS6e
	9J1Q==
X-Gm-Gg: AZFdTZfxb5D7/Jp4sLO4t1KyC5iMDZrprxaFSoyX/ks0fflBnalfGvl1K9WZZB2ma+N
	KbIDVl9WnmFwA2FhxqRu/1I4C1QFm/igJG5h6ck8vNs/T3Tqac+UxwPLaaHIo/6orP9S8UvjQPp
	LvfNe8f+LP1B5B6Az/Oe7KT3XcclEMzeEeOmAnISZdAaqszO9PuM04TqpCYUaGP3UHzj52aeslV
	xXsbWDeE/LF4LMSixj0/q3Gqr3iDuHm2JSzHXJbnuVnbUAamecNGtcsG8XQ3CTebkGeTXuHSZVh
	yshqpCale6dhSU3X2T2weNsQ8gSwGCk8b4dAOaHT7hMIa0FsExr5blBOjBIft7Na5pKiLpiRTQD
	+DpO9O+/y0MCCTQRZSIV1T7IPyTyBfVVImGrsnEeEL/2sC5B5wQ/K9r/dW0F78fOc3cMNeC3qC1
	fikz6XEGiVyrkpfxZawGCZ0A3ABkM2WT9iudJ+/z8GNY542qUSdMiwgEGWxwikw2o=
X-Received: by 2002:a05:620a:45aa:b0:93f:707f:28d2 with SMTP id af79cd13be357-94a8279bc16mr2045267685a.26.1796724906962;
        Tue, 08 Dec 2026 02:15:06 -0800 (PST)
X-Received: by 2002:a05:620a:45aa:b0:93f:707f:28d2 with SMTP id af79cd13be357-94a8279bc16mr2045263385a.26.1796724906462;
        Tue, 08 Dec 2026 02:15:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm54133555e9.4.2026.12.08.02.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:15:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v16 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Tue, 08 Dec 2026 11:14:58 +0100
Message-Id: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKLYF2sC/3XUzW7cIBAA4FeJfC4RMzD89JT3iHrAMDSWkmzXb
 KxW0b57x0na9QEulkD25/nTvE+N14Xb9P3ufVp5W9pyepUDuG93U35Krz9ZLUUuJtTotAOtzpl
 VXX6rxs9VXbhdmrIRay3INRJN8uGvleWND/Xxh5yflnY5rX8+frLhfvuPox63odKq5AhQIaVi8
 eHU2v35LT3n08vLvTymXd3MUfJdyYjEOeNsC5dcy0CyBwmxK1mRbA2SaPLgshtIdJO8dl2JRAq
 uWge1QsA4kNxBGmTn9piIvKfKVF0eSP4mxX4DNy9SLnNBDyFVsAMpHCSErhREAu3J+OBi8qPex
 aPUr3gUaZYB8BbZx1QHEuj/FGgwXUqy1oqkb5hMSESj/ABuFkA/LIA9ruCSI2YvqY4sPFjYLzv
 skz5TwmTtnCnxyDJHqz8MkjqooGenwUeMGkbWbdglrH4TYZ92b9BUTdIB0iOLjtYgrn3ejUebr
 c4h2F7tr59LY+Xzm2ygy9fmuF7/AnJni2efBAAA
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6359;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iQMq/tm6/LtF6q7r8j/R2lnD2Plk2O9WRqEWoTu+hhs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrF9ik/Udum44+1z+GRGxrt6XhFvGpXNhjwDl5i
 7mmJSyxWSSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxfYpAAKCRAFnS7L/zaE
 w+B5EACK7SX9jkpOg2sy46x5yObSpIW2ZRtUeOzn2m9OzA0OSiqHnVfaB5710/UHkQAHGy61OCv
 vArujC5LbjTDcH4tV0rsjv8P7fP9EHdBAFak7F5g5BzrUSL5Mz5As5MdR+s+okOsPxp317hJ4ei
 sjulNYwokwHrAiDrVFmsdBL48Chw0X8gHFhmO4FSSUfCPDehoveXD0fB1fOExq4hzC7MceQ4Bbx
 r80ssCbRgJX5d7pspPgGIPJSM8OpGWPu4u4MJspPT1Gr3gnX/sUKn/HNaa9NIYcLjLBv5jqyrSS
 PvNnIBe1qF+MhD/jwMl4AiPUEfxR/yhrX38/2dmS0elXLvCv/iM9jaKggTS9+3ekY31pMsQQUlV
 YZhetBIoC11wCawTWbweaIqSEzJFPcBZ/Pj01OiMd5T8UuwaXzzcd0oca9yNl2pKXZDDQydiOKN
 8c8pONBAO/831r/hTE5rkWKpcauUAqFEM+TdQCOeSkW90V9W/F5NYdWuWe8f3iEhXiDXEv8JmWy
 cW4meI7tIA5wynDBHYkvB2wbvEzxaaBAsdmVvZMsiQu0rXeN5Hj9BBmnBeOJ23rOvDdv75fn7YY
 JKXjvQE2Qat52ThUGd2m9VjTVehxac672l59Vczi/vXBQkwcSmr+x4zUKhjCkI0KlUNDZ0jOaPK
 8D4fxRgYwozD5oQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: LjABYyuUmHVtagHsUqX3uIh2fl6Ymy7p
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17d8ac cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=nZGtZXnjFvD74xmPzsAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX3bEWqjeYmvia
 UAyH2G5n47HQsr0lXO4VBxB0HLnWC7hWGZLQiA55ivn4yrQCozbT+3DtO3oBsxbmmezN7ZLzwMY
 Etqgw0PgDt4h5vdKekjNP/0iPikGWVg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX139xU6z6lYZ6
 3sz45cRSpDfio5KguQJFTUcPe3hIF+hOVlX0PI9w+RUYkYfNGCIiNMaJPldSisPSCyFBeIF6kX7
 5gPQZbPgvqguFH6spswFBb7aGzH1Jo94rtX4DtdDmA0lPRVB9w1a/whznPbMCpKScIBewgti0xy
 9pmp8ogThdlZdC26/g6lhzgb6sn9+UuxEmGs7OBIKF8GLdCPk49FwvNoXx3HxgbLnBh31foqTOq
 /my2ylGkuIVfAF9fWbXxpBSaKjyO2PN0HPLFuRJ7r2aA5zSLFKfc+cuqdKfsVTEIc2C4ZDUpXcz
 ejwbPuT3xROvxXbzxQPusLVf+xBTLF5zFGnacdziKRK0OgrQvElmY+xyQnwmZ0TYxpes+31Gioy
 d6t8g522CmfqGFVJzsHehSVl9NCIKAfj05dN3Ep63jkWlGSeM8FrPjhc3tedB6wcAOjbVqRw01U
 NPL5xElidAb5vtbDAww==
X-Proofpoint-ORIG-GUID: LjABYyuUmHVtagHsUqX3uIh2fl6Ymy7p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021508_870594_932F3F58 
X-CRM114-Status: GOOD (  31.47  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most users don't want to enable the crypto features of the Qualcomm
Crypto Engine driver. However, they still want it to scale down the
interconnect votes to 0 when unused. Additionally, more features for
this IP will be supported in the future (for instance: for secure media
playback use-cases) but this functionality will most likely require a
new in-kernel API.

The best course of action in this case is to split the driver into its
core part and sub-modules providing additional functionalities
registered with different kernel subsystems.

This series contains a single fix followed-up by a commit spanning
crypto and soc drivers doing the actual split.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v16:
- Grab a reference to the parent module to prevent the auxiliary device
  from being removed while crypto algos are being used (sashiko)
- Fix Kconfig helptext (sashiko)
- Link to v15: https://patch.msgid.link/20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com

Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   9 +--
 drivers/crypto/qce/aead.c           |  12 ++--
 drivers/crypto/qce/core.c           | 119 +++++++++++++++++++-----------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++--
 drivers/crypto/qce/skcipher.c       |  12 ++--
 drivers/soc/qcom/Kconfig            |  12 ++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 +++++++++++++++++++++++++++
 11 files changed, 197 insertions(+), 80 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


