Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9168C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OE6LTagy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JHzOwueR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YW5gxmg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=OE6LTagyBIFoJ7
	eJmSIW+qVqyQYCtl+aMDRTFLQ0JfYqcs3t1y5mQWSAwM84BMShdhV6XMmMbXeAitAsMqY3HuVKvSA
	XouLOFbuuWnmVezn4k1Ln4uto8e2xqUNi+KNHhlOwZAiZtBxAaPxUEjwnef5VnnDDK9UDUpdrhTTj
	9hEzUZHirwZ4gXubtXYlATV/V0dnZc3NGNSPwZOasvRD1BIDZ0gio2IuaowfCuRd9EgfjFYd9bomI
	TQ77kFncLQfs3fGWaPQt+jJSasUCK8GMIBNNjp3gB5MNAOuKPEH92t7IvYMtIEwh//YtsT8reoVtM
	DSgqR4NhlM3+Ruma3XUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg0J-0000000FiNr-25B8;
	Thu, 10 Dec 2026 15:24:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg0F-0000000FiNB-3UCD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:24:17 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADMRYJ3749396
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:24:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=; b=JHzOwueRmmOj3SBJ
	FFe98GnGPi86MM9M2RS3KpoNEyZWJULVWxfE785beXSreiwPIWRxp65mpv27aHX9
	eKy5dQ569vuWVjdCdc2ACFVSWlF7M4xDU7Z4CAtt/AlQoEDwqQK7gTFnCs05537/
	dzcu9TKCiADu4zWhCaax+SNgFVGEgdPTjPdTadQSDD8V7SzoHzeHEmPC6Z4dPTMJ
	fX9utaw97llN+9IwK+nC54gS6dNC54+s4l0+Tfs0G9YrqE0Q3SIix5MRw2d5XYyY
	voLCu/QKwh7C9hCuFyhCpQyACn0OiM6x1E1r/VyYuK+5S64gyZlEM+O2S+Y/IiYD
	AR4sDw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphu3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:24:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949664eec1fso53400385a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916254; x=1797521054; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=YW5gxmg5ur2F/eJthYM7phJpfbc/alg7fKHVuu4VndJkmm0fuXM94sYwhdLdyqOELg
         LVhif/nuwHubijq4VVlpI5QNWqh6U6oVEMJ1+RFaBp7lyDt/uKT5DIpsM26baE/5yYln
         VgTVBwJuXw/vy+j1jTh9ahHTiSNsBKU2409fRojX7KdnXLwATx3Eok3vZNytsyL3Kkyj
         SHfWxxr7q52ixidiYfpn56caKnGX1NXFKP+FViuZ+DqM+Y6TYmV+56d94MQyQOuhwIH3
         gICuTlfVn0jAO2jz5w0CpefyJWow3OXnzyWzgYLoZGXjnPIErsAGwb54bxYvVb+/WrLH
         NVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916254; x=1797521054;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BamtlMgqrlztSfg0k91k+jUKNDiHZ+WqmDwS1lfZVw0=;
        b=HPnzkv9j2c8ws3n5gT3XJ6FICmtR6LQKVpBia5b3kru2Rim9YPK5wRqqqDcRzdHQRZ
         ZRuLTl/AuDi2CG1XW0tj608P7eOf1A34hmnbuZgOAK6ViO1l01FEOXT5a39HqtiiZFsd
         maVeiSMr9z+iH0Yx5PSAFI49lGrZcEzqCif4X4NcnowjV76MtpFExYrq/r4puXaI8OxV
         vExN/Tp/qB6LyAzuYlLpycl1Az2CmBEtK+egRkxkQzfjypWPSa3mHP7mBnc/nBdEsS5F
         B5S/oAFZHcT72dMrBO/szfLzrtlcghPWBJqJUp56kwGJfUrlWJ6q6BMvMDN/zmb5H7bj
         gn8A==
X-Forwarded-Encrypted: i=1; AL+hErFySbopPNBd4znJHylU5tLTGEvPzG9hQTJqhfYkPLWZFru2vJvtssczXCbIAxjy7iZ0hhLIVfBy7JCnKVwLa8l6@lists.infradead.org
X-Gm-Message-State: APuU4Z/d3/vsj/mTWDBfoIdbbTzoB6wHZfovbnjyHmLl/VZUQRSSKqqe
	rbDuptj7Aw7uivLh488hdf/32gC7Gq5ukynCJE9quAkcwydWYhfK8F8ibUJTkG8P30H9w2ZQZ30
	afMy4Q9HO23Is8NgvCXJDrUJ9YJ1h15tJ1TB7wCWNPh0f2ZNhX43ziM3FWPgTSCHbfWEh1u0F5U
	7DoQ==
X-Gm-Gg: AZFdTZdXwerWQnmpv8TTG7Qy0ULFWXGSYzOQQGxqolJwTQ4Gxvg3Iy2rDw8IPkG7+ss
	X+1Xa1EbLHCLur5nNP/G2VitDD+4g+wYYyF20UHp/wamK+hKAPoCGOG7KpG1ECWOwPqwEZNL1fU
	uPlMHdTmBaoSS6IuWex9IvwCuJY1uHEr99BWVgB+6mbkw+X7PS9EitumPbwdi4SExY4lQQVjiJt
	rUCFu9/M80+H2jon8rk7VB7by9WEfm4gCAzuUA8xHUVWrWpC4NKbBtQJCLg7O1KheQEErjkNZaM
	ARNaNP8OURjh51KIanhPNqlWRZI9cGpieWIB42QnEis6Xw/LjwkcglEcj1lQ1qMxUHRPau2dAIu
	RspxPNjEbAe0VG/NM/6zM9vSxB2/w44ydid5JImhFew2owC9fDQM0IZilNNWTVi+QE0ON/j8=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744908785a.2.1796916254090;
        Thu, 10 Dec 2026 07:24:14 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr744904485a.2.1796916253622;
        Thu, 10 Dec 2026 07:24:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c104504beasm235937a12.23.2026.12.10.07.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:12 -0800 (PST)
Message-ID: <95035737-29e3-451e-9a6f-18528724fb52@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Henrik Rydberg <rydberg@bitmath.org>,
        Konrad Dybcio
 <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org,
        Marco Mattiolo <marco.mattiolo@hotmail.it>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3hiT4IjdGGRU
 lu9TMi+4fZ10lbwgVfWtih2UcMXc5xNOH6wZIg/gcMpppwiBDjqHuIlL9cvfqdXItAd8rN4OnUJ
 fXKchYadNdEuO7p90D4pwRdds1Gz3zBIiePtdZMqPQg5Fo/erlOlEd1RnWVLyyDyMXiXB9sUO75
 TrfA+YCzvNC//IllhXuGrJgxQ2MI7A9sRhXtINRjNZ+7j+fX/LI5Fdfd9BxJaf4jJ/weiOhGpL1
 M1ZIL9JJT6QL5YzczDLZlOk1QiutNJm5UHHfUh/yH3HnvtnClVLhV7AIXNvv+S8T700XABw3akN
 J8OszOo20g1a70fL4699lJclwmQkPh+uXVgWmrY6gaCp5jbxYf2IOdUsZsiC/8UCkQY6bCC7og+
 QxjG+0RFu4g5YMSkVD+NRZX5f7iOQKT0Nj9rXp1+vE5qnoIhKZNoGNUfKwwI2QaY7mqvC+zo4ZJ
 iv6V/K+ewnPLD3YF0Pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3+hCSpXDLwPQ
 4WSHptJnTENaIhh9zxtp7uWeysp7TxsGXF1pIzpDxNyl3ZYY/VqbEEQUlBfjuVDfAdxOTB79hcf
 odfVMC986Gy93kJuxuz69JCGvFZlCHU=
X-Proofpoint-ORIG-GUID: 01zBK91AnrdcpPKSWZ4JvdzQSMJfZfEu
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac41e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iClDic_369za7VNx7J0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 01zBK91AnrdcpPKSWZ4JvdzQSMJfZfEu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072415_991972_5C6A1175 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:07 AM, David Heidelberg via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@hotmail.it>
> 
> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

