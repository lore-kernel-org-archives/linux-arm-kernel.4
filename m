Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D540606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fZA+0uK5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQTeuPRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=; b=fZA+0uK5yQKzcojzsOXjV5ekKR
	6IwyN4OcmFnqm8SMMnnaNRkc61Cgm4W/rHIJlPppI4PeXDzSRUaNmb07DPxd4DEnxvdp+nHUed/e5
	MsJT/bU3SerA3PLyBRNljDctslxaHik3lPeAHh14WfNWP43r2KkX7U2qsVriAMSyfkjcaaZgWJlJi
	+dIQ8ij0bxMi8xmdXE7IJudEUIn/kyXNNrNNvyVCfJPWV/gN7KoQrR6nNusgW+7kPd4iVEGi/ByT2
	Uwssby0blkyHfA87NxaCIkWQyVKvl1VtbmvBgiy0omDcMLU1ZI58eOmaVYBRHQt/4NExDl31ltGfG
	101AQqVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRiJ-0000000AV2y-0gNR;
	Tue, 15 Dec 2026 12:33:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRiF-0000000AV0G-1tO1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:33:02 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98E5G2170529
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaadsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:32:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so76469137.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=fQTeuPRSteUzIBr27gZTuyF2lmxN2J71ChP4QaArHrUisFpEM0CBpq1bpyzzfkMAVf
         EGsJ7lMAxIDdrPqswdHiB1/rmrghN9MRIsPer2z3vd5havieJM67coSluNcSgHpN+wpB
         dfPpiR7bBTaN0fynZvt5LMNyzQ6vx1kdGc25QqMG0BuPs1KUEihnNkACxRDhKdXyKwMC
         W1/9uy27JYoHYd4cceBogBJNX5nuZW4evGm9qJrVHwqC2caLsIrrfSz1Bxp95y+0B1f+
         zqfrGwEjjz6rX/OXJd7ZDaUqFJO9BLoXWvagxekbiuLfZej/B5JcAUv1DNAjiMhe5N8O
         EKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=PCuXifs3WDZnNWcBtoMPUBn/6ELJcK9U5j27wgG0QCpti3pvIINHX2v2Ee9V9Yr2PM
         iY+t1upaXuRT7LN65i2wSKxmkbwq3g/iJrqexsJOXIhEJtCD8k74Fs3WB1i6B6bQNdpc
         701zpXmSNZ2zqUVaD+gSkSJ+O5AzWU6D5vLmbiezzM/1OHdb9Dd9rJ/vhkEawZOc4/fS
         /Hn+tNVqOi1lLFsalh0QYp1IoJNOf5lFkyVpcyzmkmeeAJMGPoZzh70E5xndLxyXWZvb
         E8zBh3XHtX2qmJ36/XfepnZVHbSwFEO16YgHonP2qKAb1mlItr+9MBFjacsf5Mz5J1z4
         wQQQ==
X-Forwarded-Encrypted: i=1; AL+hErEtGcJdbd0v9g2DAiZlT7SNYjhq2lZk1jzFC1EBFQJ/9qXur2tpCcj7S0TcYsD3Sxwq5ukYdjvved/8ZjvoGBm8@lists.infradead.org
X-Gm-Message-State: AB4q+uHKLndZgPzo/dr8yqFnfoajxMcSs0Yq+UxMd9uTZ6ChLp032hyt
	uRlK1SP7yPE58mQeDbuLWjIdNyDGUbxRgvwf6x4WjCsZk7KaGjXcs0GwJC3AnpQG7MSlWVPKatd
	dN1cuaoWo5rbZACXu9M7SyP08IF/20acHPMpgtG8AJwEz3jHSvYlF16pdilFW9LxEx8Fqh+3oVt
	OaoQ==
X-Gm-Gg: AZFdTZeOTWar4tqiZwAbdr3VaSnlaABAgRdWRcmO0UrXwz9ZK0ZWhV/hq4QCDMU7lbo
	uv6UAdCo8Rd9ve2puOpc0LVVEnutIN0vu7uRuSq1NcPI2i7bW20CLaCnV3wdx2JlISshklCEi8A
	XXZae+AAwy+/yDtY2sNxrJdqvD55T+mYSU+6fnHjBtaO3xWQiTIne5wCQ0CWQjL1Zla/47AOBAK
	xG+jHUQULMswYHWK1YgvfbsKtvEi+VvHtFsZF4X+pMpOl7Rt6NND31Uc0UTo/wBpMdvxIYwWmpU
	h+HzOom3hl9XG2X3HFrL5JcWQi7khuh4fADH5+GhyFq5eZvCjgqZEs/23Lm5CbQKjwpIng1UQKg
	5ppirv3vrd/n40fspoIhcQg2Iv1+VRs6ewnzTMSbN6nyBtAVwZ4SgIdsEnlPQnYsmxrX5oYz2pw
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454335137.34.1797337977755;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0zCVd80DMP9q
 GyQY0yhzFfQq7DYVX7244aQ9XrXGfcwjg9p9YrKHI3/LCHdUmaZrgtERia0G3LE+yLBBV9dNj3J
 4uvhvWKt9oo3Lt3G4rUENUtHNBSAlZM=
X-Proofpoint-GUID: 2ubU0hnpwors8Thiv54T6R7f-WolhB_q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4vV+XQv19Z+2
 jBYsEIaP1O9eTjjSskdU+oJNPfGUHDRHLEqZ/g7/M4w+6BRxWPqiAfyJJhkJMG66ngsAWay88Zx
 MeCyt3nuc9gs/I5YHAbRvpZc3cnEDs2ba5bCjlCD4plrldJGvjo9z0rLsDh2UBDeJg5Lizrphyu
 kI9L7osBGEuaIHL57dmcvnjuKEYAL/b3q27Qm/2cxJlijts0D+7dF+tTJ/OZHbRR57vu3xeK0Z5
 nDKca7xEKiooTAAK1kIjkt5ecvKLeVJXiKPR27eDYGIXDEkAhZeLQgaGDdAz+4GOByhaPq90mon
 z4HBQXng0LJjoTicFAqW+9LwyobMT+2tGnK1SnKxJlPSHNvWAVKt4WCMhmMQBs7CpKnh0yLUpVo
 bhu4hw7sJxpMwsvOPOOAdZfB/bgWYA==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21337b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 2ubU0hnpwors8Thiv54T6R7f-WolhB_q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043259_519800_EBBB1DBA 
X-CRM114-Status: GOOD (  12.77  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

