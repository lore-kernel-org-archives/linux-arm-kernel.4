Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B44606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jmUQaUV+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdReLjyC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=jmUQaUV+MgCzlV
	KB4/jRintkvx0P3a72uv3oSAKD8TLZB9nbiPbgp//BMaZD2hBUlBVX6oG+iSMI543dbKNJCwJFhhs
	LdX6fB+6W5Y4pyQjTyW1qX5YNQvA07cvvucanagm6uUWV/TATn6pHp9iN8csAnL6GiyOHYacElMC2
	6t/NDfRTfeMFMBazweF5vKpDLySrWu4IUkNbFYSFmnFEvUHMX9BRr9l3H7o9umaz+5tQa/q5mjZhk
	clD2Yl0u9+vj03XF/2qsaZ8Z08sBj2UQK6acNFDY5OzAvgzKNB/pzc8uj08RU17AoCpqTE62rvBmb
	RIN+/qG6OmPNiAu/8tHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXtQ-00000002YdT-0UtK;
	Fri, 18 Dec 2026 13:21:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXtN-00000002Ycj-3oe7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:21:03 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdFW471313
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa4vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:21:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso84881e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 05:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=MdReLjyCY4DftsR82H3059KCbb1ve/RgLiDIHazBbXBEK+6zG0tNlsRXq19H7TsCt0
         riXBRx23bWy8l3QQ4XPfxicUKNS5rUB89FLWfK+4q+rtCZ+rcRe1dhNG8qCaD4LTbEqW
         zkyw2gxPqS0BvURNQOZT/NsoeyLBANPXdCTrCsEU/TyFE1OVcj47WuikmfhlJl2Q7vZL
         8Mq85EfS6/mnbApJD6f3s9AiBhz+gZKA4k526yKgW9KZmAtHUuNmisl+GSA9/OUzQntg
         Vg7U3NZcvZE0mj67ielREmOmLFuEhTZabCzG/KDPLZkoLm/iZb3j2YOGcUYrK1gIHbbS
         qLwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=Xkz6KPZAZN0rCxfomjyJC+mF/sfMFCSzdexCoVCIcNupciW+UldGqsniyMcmuQU9Ky
         eIYKTAMrKzBtinPax4T+G39wd5CHEwYHDSb9jjPiqXs5QMqCBrFR4n53KKHsFHOMpXT4
         SERWuklhtjkQflJP8muQn48ronP86FmkkJqx6nHjlQznhUzu5oCQy6JL/eQwUvGknQz/
         Wd2662A4opWISsRBD/3MATWF5O/lx+HeyBvg28f62tLK3kJiNf64UKLD5XvdfVCXSfrf
         ByqdcaIPQd0+RjX6GJn089QMubzEfeq4jEv43Wg//idjtzavZwf3rvuIA0cwR/FsBIOV
         40Cg==
X-Forwarded-Encrypted: i=1; AL+hErEOq2AA7szQDPIRS/VRtnTtvQALFwuMUTTt3JIHBRlXWHVLOmGaC4KXWss8MI8V44EEqNhJ6//0U6RhC+9qPt/R@lists.infradead.org
X-Gm-Message-State: AB4q+uHE6v360RPODgUP4Md0m6IB7nP+SDztMXzjewevP5m1j18/6Y+E
	TWqeKh1ulF+hBpwBrXx4hv3IDE1SnXglpu9aYyXYq7excZbKjFI+5a76aw7Mh9VCJH2K0lmy2pq
	jTxrAS4G2p/Y7nTlYbJo86ei/tbpz46F66rX4vSmS85/F3J+VNmiseN4yuZMJTTBwMb1w+6sLNd
	qaeg==
X-Gm-Gg: AZFdTZd4+BErvqWwN/aY7V5iKVS1+CFOHN2rq12tLKzM9Rlp79YMeStmjaQKewG7JeW
	dwVg1cykIp5u6rYDMLKe49x8QbJUdlbJDz3ezewMf3+pIGgZqZihrA3DONDBy9UkGg8fVgFKRNb
	/WwAOm0lkesOcZb2HFFe7FaqBP9cNIQ6TbZC/wFrleehmsuYMnkt7l68b8cN6NFkXA79iAqVsnH
	vOmncrd4mTK9KQCYpqsazqvZzASNUVW++nYuAEc7ohizlTXussiRvdN0JlFq4tqIsNdy0H4Ksre
	DYULFaYu9BJ7z6tvuCtjMCqtPyMq3ycajd44lN96x3imA3TPyDQpJUmzzerzq+ErBAwx9p3TuTc
	6T0Qqz9dKZivTRR46skccUnvsn3+FI5siGDJjBZYsYhAPsuEtyvs2q8aO5D8JWFB7eXjusgdMFT
	co8u2X8Q==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786891e0c.5.1797600060222;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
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
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX2rHZM3ynPyeG
 3LsqADHMucsH2cyZgqPliGQTKshQCFppD1mJAi/7ZXT99OEga/EZc2CSC87cFC5cI0YOLjqHY1F
 XneO0lGi6jADPpuHXP7By9lwQcj11sA=
X-Proofpoint-GUID: wY0e9yHFOqqjumHtOvHqzbGuTHLU7GIS
X-Proofpoint-ORIG-GUID: wY0e9yHFOqqjumHtOvHqzbGuTHLU7GIS
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25333d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX9w4qwGDkHDi1
 JkBrS4OinSU8YxGRd9tO7H+mLGWtDm9/i091KGAlFwEqGIHHCLnviObnRB403J61yWREQ+7OwkX
 u4N3OZBA+gykJcqkVJJyJUXEsPSD7zxiiilIGXdCLzBTqZ1M9snQZkrmpBcd9MUTSsiWdd9iIqj
 Juv85sV6k9OCbrMPPggfXWJ5eelsd8jO44n1wl7ijgOruu48vMVTX+U4/91G7GODqCxhwgAlAhB
 QWaZ9YEFx00jSF1v+erY0u0EM9wOIfBREUjECXBTrc2LevszHU7KBp4uu5Jw+viM/Jz1B3pyUvS
 G1sMJsVbcAG0ZE/B3WXe/jDzRkhNkV5vwOA6IGTMi+Ik4T4YJf//AxOUwB3VdHrH+bDrNjKO82H
 KVf254rt4AVxkuDuTqg22mE+HP8hC9lcocWiyoGggmvviDJ5zotH7etkuSa603mL/I0L3wIuIIm
 TlVQJbDzKuhavkucRiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052101_962175_84BA59E8 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

