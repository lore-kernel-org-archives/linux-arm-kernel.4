Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71699606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VfJ4ORy0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSs1/3Uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=; b=VfJ4ORy0NqETsIDIBp18NrMmDs
	Esj9EEvJihwn3coTQmZ7xFDvsqwBGHjXXRO9RfaAQmN2MzB4qTCiTiTZycwZS1YUySrhufIKbz7h4
	fEk512egIH1HKzLAjVbqP+rKOGKGivp0GiL702em4iVEdwSNQ82qjwYtDMNErP6XPUCorRGWe1UJt
	mEGxK2L3xms37BhqEwgv7i0lMxNkHFYdanDvxztlRX1EEoKYv3VmA0l8DwTZgWwotIkMcpT218Oiu
	WpVLOD0ku+xHjLGbz1MZuQbVKYrx0usHp3wI0q7lwVN9pX1VMqOAq1OikPCMtBSoHOcFXPd/NwSJb
	ZgDx28Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhl-0000000AUmX-0wuX;
	Tue, 15 Dec 2026 12:32:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhh-0000000AUlH-3k9H
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:32:27 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U1nm2433687
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1csp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f02305c383so173314e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=WSs1/3Uv+z0roCIVDv9ewFcP2NZWw2pH+9xaWwqRIFPPpnc8C6yVPZ6KrgAqOt/o+I
         GgBhlJqgZ5c64dOM4a15NYmnt580V4qsKze/MqGhyn1UjsQos8vzf/KMoK+Dx2I7DrU5
         Bm738X6EMFK9UqitCMdx2Mf3CX4ibSIBkZwqQyTbmVdJ4CnA09DQTzQSsaN2prZyVEdk
         uM1iG6e9I9ww4ZKmF7uM8KpTqntquxSTxdSZt/stEwzeLh5PHkKeE2d6fPuQttxXFBU/
         DTYgcBRT+QPka4zxw3H0BtXMY1B9xfZICiyHiM0ef4XZnPW8yRFGQXAde0VbEt5jOonJ
         2oKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=NUdl/V2Y36mjMvfMDHGGRAxOjjcVXPGA6WNlg3QFiP2lQC70HcWalRt7sYoLnodPge
         VkfolxTxfHWpUl/aeaA3C5Q3QMmf0vPJ5GFJmgSzVfQaiA/iuQWiTZ3Jeqn5KsT/YtxB
         MH4ZULUOwPpeVmUWsD7Xb0PyD384M6EWGObwrSjt9eDRrLpD0Jqj9Rt95k68XhSriSyg
         bU3bJDEZkrAR3JMU7SWE1A6i3Yk2UMQCfMz7z1KESPEq5c4HG0qPDjytqYilSRsHu7ju
         wHSwzD1LCD2LRCyWBBGaAAFDjPQgdm2lsmva3lzQeNF7gguzcwo3hwTS0FnVLmLG+zza
         Z6EQ==
X-Forwarded-Encrypted: i=1; AL+hErGiPutBCGnqm9sVfGq/3Uc7//a4Jy8kSAHH/yBU/YpuX6uDTQouIzZw6mCpSjIt05xIQ30UpRBVnMJbryMpH+eO@lists.infradead.org
X-Gm-Message-State: AB4q+uGa1laySDBWkMU7dRODOZQ/Rxgo1KaWFD8RnJ9ijywW7wcKspIN
	qIwYPKQ+dbHUJnbnrqupW0q06OyVf1vrJROQiTbJI4g0n+hR+/ucC0w9MDxweQptsgUA40isvTm
	8EYdaHrN6YLkOVtxE7VOVsRZQk7/f9E8uIztDaW3GL/LxyRRnDF4uNb8aI78FWq8KhaTXk+rN+7
	m3Hw==
X-Gm-Gg: AZFdTZcbtE2eqEJTQK4TLz/qUSWu1l2f2n1NrfO7UAkFGTu7tZiH6BcR4DZsLB+9V+D
	JDXGiOk3+q8d1cMiQH+iXsk3tKZxgrKmtRzUeAnVSiBs0LTH+udxPTKBMqKg7Tklf3nyNfw6VHO
	IvNy9QJfThWgoa/3lHa4DS7BwmQJ/1nDWRJppceTbiuVhD4m17WPPH4+ipYEXDOnNdgeNCV7HS7
	svHVWamDGwYtjro1su9N9au0Iv11iJRpZdmQDvqTq5ocUS676ZvI8LtP/WgsZtaVtPsOC9e0K64
	7v5yeYuafDln0R3EdCU7vBZqU4qeIB5JA21+iR+Qx/0WTtlOaAigBER37W/3NwK/d5+DzGuWlwg
	8lDOJxxfvL2t7UvfzIwLkrdLAjngdmtPJ+gMfEEUbmBeJ5VF+tO6miEACV/cuq+HlZKdkh6krsQ
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152247e0c.1.1797337944079;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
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
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5Rlr2MACLBbH
 hAXbL0hutmo6/N9mfhwDLgSEuksM6TveMzPy6BLFgsx/TwrA5RkgiWs4v7wzdZdMuKnNVAvkOgW
 FYkXyFvTXDKfmSKzCJ4DwTS3eZnvDzA=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: LsshbvZrV2zZ7bn3krxx22D593fz6EAj
X-Proofpoint-GUID: LsshbvZrV2zZ7bn3krxx22D593fz6EAj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxu0PJGX95TgV
 sc5Exto8/vbj6zVA8XhjQUtB27mCL7SJnjYCzdkIaribNCRo8x1qA29eTGuAW0sAej9LVWEpXZw
 tL1soVrKOICOWNB8VfTVqF+dMEnRxI4p9ffonnf55J2BhGAfaU7QjllNMBT27rL3LQwUto729t1
 f9eON4cVd0PVwwCMSw2AX3++1H7EH2P73eq9LtK1nTV+PtUtKW7tz85QSKAa0rQS3yshLz7uASo
 Ew2Rwq6vUX7xiTZBV1v2fG+d9TWFCW532FMLljQ9AbWC1LhQNlrOSk1kyDEHk/FjI/eP3GwVzeo
 sGYYKl5OScaxjFiRMAJ2tv4DuWGuF5mRqzP9SI7slgGGYk9BOQiQ3NTu4imwlmk9lArjDLQ47sU
 ZMnW94kmQyYOhW1HprWwVePvk32xX3TDXmChu9wRk63fbAcyF/b5nG0tyLypCCeEaTigU0Cwohz
 58w6+43HVgwzfRKhu9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043225_927064_2480319B 
X-CRM114-Status: GOOD (  14.07  )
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

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

