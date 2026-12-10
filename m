Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D166606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5h6i19L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye15i6Tt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HwpiY8ng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=; b=x5h6i19LSy7GNW
	Fz6CPIsd9OgmgxEg7znuJPrzxKtFQi5NVV+/Zu7emwIWsKSHeS/8D1r28NnqRlOSxxwsahllb5zol
	1O04xtVZc/MZc5/nByPcNgrzRTLdkPtTmoB+HzKUNxat8++hOyFztqjT42CQqq7vBDPlDYgpIuEOF
	Y0YPFo3URGHpn4CCbZIKWzK8JO3M+I//hBHcqcVa9bHlw8fVb3aRIkCs3T5ndvKcxkRiTYzj0cPAG
	lIYxJqVL829w9aL1HqRy3dNuC+nRTwLKZnr+hcSr0/uzJ9vAlKSaniubVvP3Sg8zokbyXJfNa7oP+
	fUZgVFxIiDF7GtSQDK3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUCB-0000000DjK5-42mH;
	Thu, 10 Dec 2026 02:47:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUC8-0000000DjJ8-01XB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 02:47:45 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9La9nS712984
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=; b=Ye15i6TtSmQJf9YT
	AZiTezilzspUn/NQTPyrt7DLGidocCHzm0WxOSqxB2HOapwzm7oGpFK4NsQPPmmO
	MMDn3297nOfqy0Rv5AD30XxoeNn5QT8nrEUP0NFRarP4i9MBQZoFKKpcXuZvgb2R
	pnRe6cipuXU7F54Nhi/oa9+eNn33aT9Y1qcAnBXeTuxGhLfqTtXK092QN1Z/ee0Y
	V8mVzaXx/l70OGD7Odgm4Tm29OJMHm6YUQyWsVGtMImryboyEPcc3ZzAvVLEEn6U
	VXjyzZG/G+G85LJj+I3ZwHdyE/aZSpZPLf6H3krt0d0AvCA9jrgFfke8GbW+fRaI
	EaoEpg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591bm63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:47:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1370021a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 18:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796870861; x=1797475661; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=HwpiY8ngfhKThcfFIiQCPV+KwZbOrOHVRhgFDMqBExAudlmH/8jgjY9zgbvGsxdRZd
         0SoaMmrdb2MdIXghOB+lbDwOTkE/Xhn5ZViNaWWPr5Zx8yuWUr7cz+tRFWCJVsQllTou
         GI0agaaKyviQtzRRERx+wdE7lIYQhHYRWXlWm3HCcboPSp3FBoA9RyGGpcsF8+x/mnVt
         Hy4LoOP4+O4QPZDFLQY/2k+238NAReRnGVt5WE5B06qVTf5M/1eNj2+B7fLYqwTw8N/1
         iUDe3ObjfgCHp6UC/mj63zc/JJ+/a2jRSSkPIlOEQzsb6gdHgGMYiyAtm8L+lOmL3Q/j
         7LEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870861; x=1797475661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=mCxNqpshy2uheG4O8vLGFdWmxXy9JZOr6jZPnxhqkH80AbLwV5ad6BuE7eGFnFi9bh
         oyngn05CDzkfDJIwLFE80dh1B7fX+it9nhzYXsfsS3p6sECJZEAqmfGj+XnOpSOPSo9U
         CRFYpCrLYm9Ul36boR4ln6tGi0V0rho6ggtAYHLcpYSmg9rqdcjse9Iznukv74988k4a
         MTzk34zluXlqSbSExxg2mpsbgr5zfEsVFXy9CBldPYoNCnQel3Vm2JKcbR+DKD6eU48B
         skAr6KWlctpNrzcTza2jWL03QE+tdGxV4rhu5tvf5vn/TeUIK6hCJJLWaztjr9SsGvV+
         /0QA==
X-Forwarded-Encrypted: i=1; AL+hErF+8+7JOsTmBSHr2wb8Xf8/miTJhK9JpmpItdsIrYETj/xq9Bb5Vp+6G2OIG8hOMv5NkGJx7N4B/UIayeVRaLML@lists.infradead.org
X-Gm-Message-State: AB4q+uG2ZwsFwKUxzeUXtkXmhsiJ1QZ5sqfAClu/N+kM/y+KMOBHIECO
	3Hb34o/XHnzKG2W1jc54vm64wqlE7eDEx+R2lS+OYcn3zfd2JPq7/oeqF0duLNzswTTcME1hDLK
	bwM+a8sE5oYejVTTB0iaeIGEQPd1TyP3IphEINj0tenN6VoSSQVzFyiUF9u4wPSr3I4K2iM0SHo
	e8uQ==
X-Gm-Gg: AZFdTZfJgeW2sbWsKAjtV1R/Acbmnt84b6lPU5Wjv/yizLOL+wyGRFMh6bBWRMG5TCa
	dekhal1m5nWz9La4hdIQVc2riV0xHYrSNiFnNbVdg+0toxC+EOY7kRwsNUeblIdrmEpkrxEAYtk
	8K8XoJg/wuAKGCOgIrjx74Wogz1wO+wITxQ1rPOIFS3PegtifFGCB65W2K6QDQaliyZ8Skor5eu
	Lt0zfmsBbnVr1hoZwVlRC5sP6QGD8EJmui5E0sVPcM8S9l0wPIjTr9uBVhil3/YPhyExJzcS4ii
	6tliRQsYxbSDtWV9Ez/e8tRAgTvevgId34NwCWHe7GcuIB3RmxAWwGSJUv3ACvFbjy2ndmAdP6g
	cr0sD0eOVIOqTP71Lsz5oa2IfIrkB+kw0AbtzOqckHnLdDU/Rr0/5p8VcLhXlKht5s533EDMKP4
	EkAAOsedMgpdGbGFrkjRXRgZm4ifCr4Pp7KTw4lg==
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816925a91.33.1796870861349;
        Wed, 09 Dec 2026 18:47:41 -0800 (PST)
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816907a91.33.1796870860842;
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Received: from [10.133.33.123] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f908e7asm574903a91.2.2026.12.09.18.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Message-ID: <b4e5bee0-ce6d-4e2e-a8d4-17e566e204bc@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:47:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8ODXCpAKmAckcPOmqHwfKFp183jRoisE
X-Proofpoint-ORIG-GUID: 8ODXCpAKmAckcPOmqHwfKFp183jRoisE
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1a12ce cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5NgF99BxXbuS0FIPFQgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfXyXy+Ck7KcgZD
 5TbSWciMZ+QkuEe3piAlFtpnVvXL/soKWe/uK035EI9fIXp7QWPoIewidDFoBeOKqCEXPTmBBT+
 M5lAlvQUgwNdHBlFDG7450ynGLnEPrg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX6R6LKI5Qacyl
 G+5bBDKLALykup6Ce51VjTQ7zeJXEaC1vQM4lcjgFOkanWVX1O88/Ck/T3UX9qM/a/4KVUAKFle
 cnFWYAVKO9bZRrinVYchMpqLCRNqTdb7gdk8njnGc8BIbmE0FUMtMk5QIxq1RT7WeMDy+ek7q3h
 03ySkoe5j4hChlSKyRhFPnLTq6+ETV8ZfWGIHIOaohKdIiSuMNtEZx0EzofxLl72LVLfyvtPUiT
 mmaqODtBhW1aXXG7s67lFKtMeJ4bW/eN5nedNRr6CdNmH/c2nXefOD/nTQ5fKiI7QhA4dBb+W8k
 qs3xJx55g2K45fXmfZTwW2cJYZX4rzxqIYDaDPE9AGu//sYvv/Wr2wsmkJBiQ84Ofp/W/xVYy4w
 RYbCwhUE4nBqysR/ptz02ZdSrrwwCdtaI3bukrriv551WoNXuT1la1rhg3nhQJMUE70t4TcLwz9
 1T8N0J032dxXLEI03IQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_184744_063065_0CFBFEE1 
X-CRM114-Status: GOOD (  16.01  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 9:44 AM, Jie Gan wrote:
> Add DT nodes to enable
> ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
> devices on QCOM Eliza Soc.
> 
> dt-binding dependency for fixing the probe issue of the TraceNoC device.
> https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

The dependent dt-binding patch already applied on linux-next git.

Thanks,
Jie

> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
> Changes in v3:
> - Collect tags from Rob and Abel.
> - Correct the placement order of the tpdm-modem-1 device.
> - Link to v2: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com
> 
> Changes in v2:
> - add qcom,cmb-element-bits property for modem static tpdm devices
> - drop port2 of the wpss_replicator device as the dt-binding only allows
>    port0 and port1.
> - Link to v1: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v1-0-e1679ce78547@oss.qualcomm.com
> 
> ---
> Jie Gan (2):
>        dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
>        arm64: dts: qcom: eliza: Add CoreSight debug nodes
> 
>   .../bindings/arm/qcom,coresight-ctcu.yaml          |    1 +
>   arch/arm64/boot/dts/qcom/eliza.dtsi                | 2137 ++++++++++++++++++++
>   2 files changed, 2138 insertions(+)
> ---
> base-commit: 2c0da72bad5631bda9c70dcfbe3497a0ebd9f936
> change-id: 20260902-add-coresight-nodes-for-eliza-44a20d730a78
> prerequisite-change-id: 20261118-fix-tracenoc-probe-bf8025cad2ca:v1
> prerequisite-patch-id: 1a8b6c3c6cbeffe85cf7e9ba18047b9e7f93a059
> prerequisite-patch-id: 3e735b506605c095cd5145cbbf6d05e52865b923
> prerequisite-patch-id: 54676cd3a27d629eae2579b3f806765d2d2f4596
> prerequisite-patch-id: 90f74c034275c8673d6c5b44692297a4899e4bfb
> 
> Best regards,


