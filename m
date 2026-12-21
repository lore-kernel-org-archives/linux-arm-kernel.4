Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2FF60A260A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2FYfV3qq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlBg3IGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=2FYfV3qqJqRbxS
	hPtjcEmE2KqnvK7QquZM5AXr9lWBo3dimxFY55DyUAcQK1DR4ASwbMitsK3bO87XEwepz20r5FaBT
	R2IfCwz+In/mRMI/X/6s9TWqIFLXJt0PH0RAk45ETliVNJV3VhoEkzOg80pwgl6T7QC3sqbQDCcTF
	4Oax1XuF58yhz06c/CoglVtu3sgScDUgTjlnpDeNsWufNP7dqUJuV3tDRuU6JmdWPSarFg7uelEo4
	Qg0omdySPSRdsDfYthyvKRgnmjicg3AxsLE/aZkZgfpgTmiFtWgbjmZnT964/GZI2kX6Wr5euehAl
	Hg740xNr8vI+6EUCzFvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdYY-000000089op-1Tik;
	Mon, 21 Dec 2026 13:36:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdYU-000000089nr-10dK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:36:01 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBi0MX435919
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=R5l5s33Q1+XK8G6P
	cnA9EaU1PXHsKUNZSjmd2g3FLyvv/r0xXnyBgpmb7N/JgV4LWgkTxu6LYO/jrxKD
	f9ZYRpdNiE7vZuCvs6MmL5eytjc5CRXDj0unUstLOco7xvyfQkdJi3IzNysgdqMu
	Yuu8pyK0YcHI+i1qzKpc7FApefyA+2qX9r0JtBcPuh/dbQScZc2GMiBZzhliuUlX
	eDh6ShbLuu6lUg5O9G+/m9y6DTmHy/XBcE3VHspJFp79phPsqSxDVE7mv2LU/6So
	ja0L1ezNP10Gb8O1odXB1v+mH2nggcdugjRMqumZ00lLRqq1zQH7zdBI5nRM5z2l
	rl2Rlw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8an9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:35:57 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1e92a0f20so26165e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860156; x=1798464956; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=UlBg3IGqlKl8BoHgto2uqZugWbA7zEZbPvR3NMi8uKvZwGPxc7iXnYi/peLLWARd/b
         F+LNTpUvjsHTFXhUF+wOd04x5HOjWUSeX0aVjs9AsVoB7azlqYFvBHbsjskNaLkqAjr2
         aMyHF4U0neHoyA8onwI2M/KuqzUA8/pPwTSAn/Z1GiDpL+O0Kpsw6udGKmExY0hko/Xr
         lrIU5M6WJYjajlkpR8yMPu8cci+wpFTEU/hu8Z6GSlMMp7N8JITxpc9O75G0tHCc/qif
         OXKPQYQacH3QNRnRAuCirU09HSa3M2bjgfLJL3UJ6Ma0sivDyFYA4WpUMEQTyfWzNWzY
         wcew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860156; x=1798464956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=CSxoTKhdHDcGkaaE4/nzxbEo1GmSqH4lH1ougPU0RoDZq8Vk1ZLx6gO3e/QZ+x1a9L
         HZev/0F0j4QqdtlbnnCz9PjTOkEfLeaFJfYomIt1UqTt9w3boXhPdcTxKQQ4l/Z7RKPA
         D7JreUMHH+C5uLXUQ6a7WhLe5l0aDLrCzFGe28rTH//sUbzh0zReNsCvcYhOdXfFzT77
         QgQPkglC+/y3//xWt4jtmVTFTX79/uPgjfs0yopt+zRTXzxZ1wnv/PmT5LtuzFBW6Fgu
         0P9fgx/ZeEHoyqJQAIN3L1CQEkgFrzp393dor/WMOV2GjyqK2EuzdrDv3U6lojUlHo4G
         am+Q==
X-Forwarded-Encrypted: i=1; AL+hErG+a5kRDjz3NRPpCjoz0IfdqQVal6Kd02qg8vwZH8SilCqMSnRpKmrPS19/0FqhbzuzxA3l9QhY0tHIZq0pvVba@lists.infradead.org
X-Gm-Message-State: AB4q+uHb9Vmc1s/s6Dn5WIeTkPnk01khucdU6sfdBQTZHgGKDJ0HUHSg
	8ovSog1OgmWZQ7IRU9NgIM5EmcyKvqopo/wy/zvKJsSvyXfWFNEkKS+R9L8YBgI0XKCcLs0X6BB
	l7x/flxMO6dl7hTVkGXmf/e+tez8Rp0UZVcdphGZYJSsujN4C5v3Z4RG8JFyKrNYtWyiDQ928Yg
	v0twcMeuVC4g==
X-Gm-Gg: AZFdTZfHviHvgzsrs4xM61sI/y1R08aJCDuI7pQnlJpmr0V+oCzfDMSkSJwC81IFmIX
	cdFfSIRwtGiBc3bkvGdPQsB6tPTbQhgRW3jEWfHEV1TnFEhbwaOQLX2lZmHJZ7DoxnA/w6arpft
	6vUgmNGAMziKZf5SEok666ecAXfK5NMgx1JIgnZlfLVkuxq3VLV5RRzNFlOyPTZfL3uAf4OQNHY
	S4RhTVHZN1clOpTyQg+DeuZqwzOdggG1C+Pd8k9H0c38bc+keKtIkzyKFSXDUJLgPQi/KyQzvdD
	2n5bRvbz4ui4+S1618Lthu6WEEI72nNbdh2sTbCgM3ZcEKO/MOs07vALaMgLMVGCz7WgW0wsa1C
	w6cPNgiwSQ5A1Cwt9UW4SAIxTK2GOLgCxNKyFJPnrf9KtaBJ5ov2u5h2wv/TTMyfdV2vPzhqTX2
	POAmO2PQ==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748120e0c.4.1797860156416;
        Mon, 21 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748091e0c.4.1797860155965;
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Message-ID: <ca0d95b6-19db-4d4f-8a3b-dbb17b68496e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pJRfU3G6Q6w3HPRRKj9gaUcols7zW9nT
X-Proofpoint-GUID: pJRfU3G6Q6w3HPRRKj9gaUcols7zW9nT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX5xTAd1oa6m10
 +Scuh//DnxC/m5hMZMmi1ACKfIQJf0h7dtoQwRlz7C0UkmuK1Cb4W8Z3kwZWA6CtKRoraPXmulg
 F7e5nl9cKcYa4b0dldwLkWLD46QoEioEC+oWStRt519DxXPvRfZ/AUVgf+iUeRjQlpJvKW3zNIp
 x2+9wN7h1VD8fH0Y33g1jGI7FHF4L1u5zdClzT8hqQbA92OJNFUEmprELaqxeH365OmymwxwID5
 8izi0+ysS98IdkZcAAsQQoQJLCI6q0nnDFIbFTawOhNMSxZw+Us45pesZmnYfEerVDNpTdqFUXF
 PWElHywcjLvpDR5i4is+xWCDpj1Ka06Yq8VdAX+WsB7QYb2Ue+gN7p792ZJ6bzCp6JXFX/C5w6O
 gjeR9xmqDm4ao2L0LnPUTC3ufyooqZ3QuQ4rpN+PjxZHzfnAcUVunAGR3qZ6zDYaBdwBrG3jzvl
 h2jSRdnX5DwOknlOG3Q==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b292b3d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fNMmvbdrdlD2suN_VgQA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX7sf+y7nU40fK
 IZPXOIVx3kQXoSwAC+N0vYaRma1xwg5gElFkGqBKihYAEx0k57v6Mx1Po/wSh97CvBzyxvfQIfX
 QEOxzXoHDNDcNIEt+Up/9mvQtyUwNo8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_053559_894325_DB03CC4F 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza board does not include a camera sensor in its
> default hardware configuration. Introducing a device tree overlay
> to support optional integration of the IMX577 sensor via CSIPHY0.
> 
> The IMX577 module provides the sensor clock from its on-board oscillator.
> 
> Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

