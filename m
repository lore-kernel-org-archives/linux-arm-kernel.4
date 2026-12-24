Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73E3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rh8/ww8O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nDzZJaYY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxWb0hk/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=; b=Rh8/ww8OeXbeub
	I30VYGAfDPHZLoSP8Lj0ogXrM208rOpnx9EHjRnTIig2JRyCpyi1ydNUtw8Q1MZAjdYptA4PsuDyc
	jynUN0dNOS+8eBmwelji7OKnfI9SAJVLDikg0TN77jR6i481q5PiJCkZ/diQUoQz27+q+mEpbV/w1
	SWh9D95W3KdJccNQT9bkM23umIJ7TTj20rOLw4zu/IKhn0BtZ2+hkzI/1/M0uZ65L3O4bE1M1u3Og
	lbFIwk0ohuq+7Gbtl6ygMC9XprOl4AKCk5pRqVBxLb3AXSlI1U6CmXsB+DhNr42g21obvvqvMzmUO
	7dYC/go8bo8t2Hzxm+Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHp-0000000Fm9U-2G1k;
	Thu, 24 Dec 2026 23:31:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsHX-0000000Flul-3ybv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:37 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKltQZ082228
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=; b=nDzZJaYYFCW0b9Nw
	pDlWnPA6idnLvmKDtj5tj+rGztO98Qyq0vAQdyJ7RLMqwDc1ANvBonYpx15tN30z
	ey8NKFTO1RwIIiUPJZDLTAHhbG0Upbdy+9E6rIEtNzcf4HxxFMfXcxXW36kl+1b4
	k+oSggedpAau6nUOZgOrJt17DbQYnEDmgWY/2EHaenpH2eqb2tWV2NH2JexiN4li
	oD4zQHbEfE1/HHX+e2J7m+bxzVxcSipNsJS2IDOnl2lVGEQCPT1FNzeU9A5Kkyly
	l5OkL5y8zKi8Gr2xC3mD8EneUdihcOtvqrg1WX0q66KVPF1ORFaR6Bi0CWKm7JQ3
	BFDIEA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw73y67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 23:31:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so465506685a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 15:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155094; x=1798759894; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
        b=UxWb0hk/nwuIEtTkPGvAYc0VUkLZFQ+0J7ZOzuOYacwNFiuy+RUdXeenIBuRgUGAw5
         zD0cLdSMWDw4Ity9gqUrAqzixSQ2wsm4HWv46CIs1jc8RMo03v+lV1WAQLCzJrQOojPz
         aLjalEgWBYBUk8Hh44T10iADaj9bgke3ZMbcFyEOG6vgi/5/vmfcNUMfcwrh+8hPgjHJ
         PDqHzFge8YhLLyDLsCMJ4PvUf94dt1T+dG02duP6MOy1jg/TLFS1bPYlKosuBgAg00CF
         G3U4f/i7J+9ntB/6/mwgZSSQOrDlNpLgXvUVHQr49haFFg5eTR3fsNHtu3eUk7FPhAkd
         h/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155094; x=1798759894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
        b=hHMiYq3A8tsUCNnR/3/8p0APPrni6l12emuIlWkByNjPGlBR4D81U2kIwimYSZ0afF
         icW7eMPThYcdEk5qgjtdsqJOU2qwNztE2yeHjKeogerj5mZWVfIRamMeWKV09UqAX9Xf
         Lj3dGRvLgCPf1Owed5vkFf9wFbGIIMc2TGjYW88GgJ0c5CzDGJAthA38NZwWMSL+Gz6C
         Kt/fbW2TQox6quNKimygSM9gv8M7sZCj0aNE8aDymDSiDXI6gRBFZr8KABMPeLZj6c9h
         6J9OFSFXIBIoEhwRpHQl/tPXaTkpV+cIk87SzPHEPCQqKMsi89+iD0CWQviJYtxB2rtv
         gx+A==
X-Forwarded-Encrypted: i=1; AL+hErHOEuLS4rfxKU3UT683TUovg9qRfj5xfPkiOJHSE5/DpTIedwnuhrbAllj7ck07z508m8wGPZzh88zEHflOuJzQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFslq4MR/Jk4enLQkBu4oj8fYRmPrjy8KyZbRioT6BLCmRCdTnY
	8YCSrcd5tCziZaAT8RyMUERtcqaIkYfc4/b/iaQUx4FiQbkb+39/m+FTCgImClGRNEoBn+TbiY0
	cmeYRBIpGZ8iAN83ruIDUw8PVL7DrLI9RX5Xf9e+Z8rux3JuyCix71xDdVdikYaTd5uva04YEaK
	q+f/nmBYAW4w==
X-Gm-Gg: AZFdTZc9Hy25bQBZdlOlNp5rDykbfwJ8uhr2C7UleOddq7fVnueiFX7WX4Wfc5EFNIg
	YKGGjzEkUpWWW8JIRu8NAznfx+ABaAiaLcWO8CS9gi+fbQE+E85XwXrCIRP75osdxIWle5FH60q
	Wtp0lTk4NX6I09jP3G9qu+aNe66+gMpIadDJXQb32D1n6Ivat8QX3BaGTGiew9jqoewgurSd9fl
	gTR4Hm0BF4NjbBetsX60UF+jr9MYOv5DcYAtMeJ9qaRj6hGfmrrIcGsWWAZ4Abv4q09fTfOkcrY
	G3DPaTDfROoSZ29QSBVRs/UDVf6QQhbPrJGrNIIqxIgbx5j5+EL2qeAYhEATxwieJP885w9L47s
	nGVQou3yxHvXxsdVYtMt+pOuMMgAo+L3owUc842WDIWUgwoKNxAiulI0nr3uHgz+hdQ2ax6/vJR
	8SV6AY2SrWG4SietB9tMGdJeBce6woo6SF/ARkZG2QBKNWO7kU2OKs4wVzVeQKqWLz0pvm7WIz
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id af79cd13be357-9562e8b3c3emr1984911585a.71.1798155094200;
        Thu, 24 Dec 2026 15:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id af79cd13be357-9562e8b3c3emr1984904485a.71.1798155093544;
        Thu, 24 Dec 2026 15:31:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:05 +0200
Subject: [PATCH v3 2/6] iommu/msm: track a context master per device and
 IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-2-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6057;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Kbn93bRKOPuGrhRPOOj12pIjsMyuMeltjsYs6Zbfmz0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatBCU6d+2wAFAh4YSXu5TSdHrtDi9oSLHIyi
 lEjgKjG3TSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQQAKCRCLPIo+Aiko
 1aN/B/49wl5L7nCRTV21YKH0P9Bqj+/KKyxvpoAwxl6RtXfXmoxkIpQ71L6oD/kAN/tnRsckTyt
 YPK6Xis7EynkKDY1flJ9Y3M59ce+vepY7V0gacwDqe58G2sb6401Jy8WkY89Otbd3wZ/wkNiPLq
 ulpQTrzscrNr6u8WXYdkMvhHtb7R9fs5Amdkbim2kcJwmwlU4i5Sabso++oOOOXxvdF6YjaoF1z
 kJYIYo4t2VN8At+OxcKWsbaHHlBdeCUc5gX57hkiYCy7Rka8hPxwT3JUeyaLWLrHAJyIpDtvN/P
 0lp6UbXOSpyw/0QAMLH1eVPqEBLlEDycG7MYgJJjeV9VHEoZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 0x-wdIIsmnQL_-mHtKoJrmBV83mIdybu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX4Fi9T51blNGf
 CdVgsjYhWA+lMn6HVmu+zITYiDXJv1Htf6mmnDXpfYoeK3nEDjWcCseiW9VsmgdyQTMxJLde4Vx
 mbHFqysVwDjZOcO26Fejlai2kv2nxIRZnRSEDJ7OCLL1sk2kwnqTJtLfnJk5OcBsALymnBJkjwm
 /ufPPLIEgo7qNptgDFZSFxrMe4EQfg07i+LYQEWxHn919p3gM2obo1tYJ8z7D2dN/TdHsdqk8xy
 gYSjQEJJpwVFU782TCp2ipU2gPzwC7xpwefBr9W3DsswRieo3aMKktZTh5gVvqCoVSfVgL0SuK/
 pVKh7hHpURtTI/y7RfiB2+CcuQFeOx7p107hsqglvsSnXxZ2F5W3W/2y0sDTzcJXek3KcSZ3dd8
 LFjJtx/gH4bgB0AnRGj6jdpocaDPXH1FsfG1V6xbw06E80f8CfxdiT02hNSENmjuWmWXHl7v6sK
 OETzTBX48obbfilbN1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX9Ka8xz6CgnXh
 SqYDjfGKxo8qk/Ip9BefVhnFLzhtrfACAuv4jxlT0bhE6J0i4YhqG5IUngkL8AqUD/+c3v+oIrM
 KNAlHLtwjgb9WcHZgHjFOk3hwl+PdPE=
X-Proofpoint-ORIG-GUID: 0x-wdIIsmnQL_-mHtKoJrmBV83mIdybu
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dab56 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=NB2GtN1_7RWpjchEhWAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153136_207843_0E1BF645 
X-CRM114-Status: GOOD (  26.30  )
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

insert_iommu_master() decided whether to allocate a struct
msm_iommu_ctx_dev by testing whether the IOMMU's ctx_list was empty,
caching the result in dev_iommu_priv, then unconditionally dereferenced
the master:

	master = dev_iommu_priv_get(dev);
	if (list_empty(&(*iommu)->ctx_list)) {
		master = kzalloc_obj(...);
		...
	}
	for (sid = 0; sid < master->num_mids; sid++)

Neither key is right. A master describes one device on one IOMMU
instance: the attach and lookup paths find a device on an IOMMU by
walking that IOMMU's ctx_list for a master whose of_node matches. The
ctx_list emptiness test is per-IOMMU, and the dev_iommu_priv cache is
per-device, so the two disagree as soon as one device spans several
IOMMUs. On apq8064 the GPU uses &gfx3d and &gfx3d1 and the display
controller uses &mdp_port0 and &mdp_port1, each instance carrying the
same stream IDs.

The per-device cache also turns into a NULL dereference. When the first
of a device's IOMMUs registers, iommu_device_register() walks the bus and
drives ->of_xlate(), which links a master onto that IOMMU's ctx_list. The
device cannot finish probing because its second IOMMU is not registered
yet (-EPROBE_DEFER); that tears down dev->iommu and drops the cached
master, but the master stays linked on the first IOMMU's ctx_list. Once
the second IOMMU registers, its bus walk replays of_iommu_configure() for
all of the device's entries, so ->of_xlate() runs again for the first
IOMMU: dev_iommu_priv is NULL while ctx_list is not empty, allocation is
skipped and master->num_mids dereferences NULL:

  qcom_iommu_of_xlate from of_iommu_xlate
  of_iommu_xlate from of_iommu_configure
  of_iommu_configure from platform_dma_configure
  platform_dma_configure from __iommu_probe_device
  __iommu_probe_device from probe_iommu_group
  probe_iommu_group from bus_for_each_dev
  bus_for_each_dev from iommu_device_register
  iommu_device_register from msm_iommu_probe

The faulty guard has been there since the driver gained generic master
bindings, but it stayed dormant for years because a device's ->of_xlate()
only ran once all of its IOMMUs were present. It became reachable when
iommu_fwspec_init() started deferring per instance on the ->ready flag,
which is what lets a master be stranded on the first IOMMU and then have
->of_xlate() replayed with dev_iommu_priv already reset. Hence the two
Fixes below: the first introduced the guard, the second made it fatal.

Look the master up in the target IOMMU's ctx_list instead, allocating one
only when that IOMMU has none for the device yet. Each instance now keeps
its own master and gets programmed with the full set of stream IDs.

That replay also means a master outlives the attempt that built it, so
the stream IDs it already holds have to be dropped before the next
attempt collects them again, or every ID is seen twice and the whole set
is reported as repeated. dev_iommu_priv is now free, and it is allocated
and cleared together with dev->iommu, so use it to recognise the first
->of_xlate() of an attempt and reset the device's masters there.

Fixes: f78ebca8ff3d ("iommu/msm: Add support for generic master bindings")
Fixes: da33e87bd2bf ("iommu: Handle yet another race around registration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 49 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 3c5e3e4f738d..70355384616d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -603,24 +603,51 @@ static void print_ctx_regs(void __iomem *base, int ctx)
 	       GET_SCTLR(base, ctx), GET_ACTLR(base, ctx));
 }
 
+/*
+ * ->of_xlate() is replayed from scratch every time the client device's probe
+ * is retried, so the stream IDs gathered by the previous attempt have to be
+ * dropped before the new set is collected. dev_iommu_priv lives in dev->iommu,
+ * which the IOMMU core frees whenever an attempt fails, so a NULL value marks
+ * the first ->of_xlate() call of a pass. The device itself is stored as the
+ * marker, its value is never used.
+ */
+static void start_of_xlate_pass(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+	struct msm_iommu_ctx_dev *master;
+
+	if (dev_iommu_priv_get(dev))
+		return;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		list_for_each_entry(master, &iommu->ctx_list, list)
+			if (master->of_node == dev->of_node)
+				master->num_mids = 0;
+
+	dev_iommu_priv_set(dev, dev);
+}
+
 static int insert_iommu_master(struct device *dev,
 				struct msm_iommu_dev **iommu,
 				const struct of_phandle_args *spec)
 {
-	struct msm_iommu_ctx_dev *master = dev_iommu_priv_get(dev);
+	struct msm_iommu_ctx_dev *master;
 	int sid;
 
-	if (list_empty(&(*iommu)->ctx_list)) {
-		master = kzalloc_obj(*master, GFP_ATOMIC);
-		if (!master) {
-			dev_err(dev, "Failed to allocate iommu_master\n");
-			return -ENOMEM;
-		}
-		master->of_node = dev->of_node;
-		list_add(&master->list, &(*iommu)->ctx_list);
-		dev_iommu_priv_set(dev, master);
+	/* A master describes one device on one IOMMU instance. */
+	list_for_each_entry(master, &(*iommu)->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			goto add_sid;
+
+	master = kzalloc_obj(*master, GFP_ATOMIC);
+	if (!master) {
+		dev_err(dev, "Failed to allocate iommu_master\n");
+		return -ENOMEM;
 	}
+	master->of_node = dev->of_node;
+	list_add(&master->list, &(*iommu)->ctx_list);
 
+add_sid:
 	for (sid = 0; sid < master->num_mids; sid++)
 		if (master->mids[sid] == spec->args[0]) {
 			dev_warn(dev, "Stream ID 0x%x repeated; ignoring\n",
@@ -655,6 +682,8 @@ static int qcom_iommu_of_xlate(struct device *dev,
 		goto fail;
 	}
 
+	start_of_xlate_pass(dev);
+
 	ret = insert_iommu_master(dev, &iommu, spec);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);

-- 
2.47.3


