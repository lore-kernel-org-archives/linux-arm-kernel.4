Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0AE606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COBLRSyq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PPDyInTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTlce41J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=COBLRSyqk0ChXt
	rG7HnlTbMrin6hny9RhxZJ/Q2ddu3suVfBE2tTl2kssl9Q3mRiqqZAt9wZwxAL6eUu/ClGbOU/oWX
	SbcfMeYFS8gpLtU/+5UsmRFjklh83k4BxI21I8pMEeDVJt3+hYwTKLgDkqHCLo1QahsCQ789SqD42
	pUi7lBai5i4Wc/Pi9+y4ZK7ZGnvHXX/0udJVpx1U0a3iiyTwOGlvgzlVMq6LcQZx7bn6TdemXWRhB
	Kg6kWVEBPEY8zKRbTaYXymP8z9F3vxK6b0UBpFGX2aBpSv1HnWOr63OBEn+NMS1x0L0iqHbHa/YXa
	VYVBwvxIgaIL0a6KEigA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0CI-00000004T16-0gXp;
	Mon, 30 Nov 2026 12:09:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0CF-00000004T0H-13Ky
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:09:28 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkaR3935371
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=; b=PPDyInTzZ4KYpsd3
	9wrCDfJP8cbV1IUtXe07gMv5Wti3lLnNqbj7Lu2bM0koYFqjWtLW+SJdwOMhVDwY
	3nRCPGqaoYYemLeNtfQL2PMWT6oFWeJS/wxhOVC114tqiCIBfo7GE+m9yRB16Fye
	wsteg3VuERvekXWfsCavq2s2OrmP3xOKWUngnfM5n04Fm2T6/u4mufyPSKPY7LhW
	Jz67k0U2YXGydJ0gdcFNuOE8RAyJxWMA8fQkz68f3zOvmhF7b0OrFBlhrWmIrwD9
	qN/HYPAb81XYPkOJ0lqGsNh3YacVuNKNxJ/aKR7Pvz/0XmcaTYRMnXPSq8xYonna
	iKpjhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjq80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:09:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so93746685a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040565; x=1796645365; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=PTlce41J5tlAXp5q0yixqOmD7HAk5wMiOt1y/qnvlj6SfRohwUSj6kNeKopYyXWRTK
         UZywzOnOw/y6VGxMaOgPQtI+qMVxjke97iqu9zke+U8uhvxKLbwF5g9Et32v4UKj8Ml1
         ZNiN+ZhL70w3D2pu5UVHsMbdaXiQJGE5StbYXVtLoek50msc7mSKWlOkv6tEv/L94e0H
         klArt0KlmARbuObky9zx1Xoc+c33kGgDwAPooa+9WbOgNT4iL5+2GDFOZq3C0mcPz8k8
         O4n6q+4/fxfG2cqQoNA2Eaob9p9h9S1iMpqPW3MTyP3WKstp/LkHqOtQerEVj9XTHdhK
         fmpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040565; x=1796645365;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IloxefkNwV6VK3uJpw9b68dLbSB+GpIhDCL92Hjf8zc=;
        b=MPD02Q8XR25OwT/DVXePk9izoOada88erPse6vRd0HBJhkeFa5suGbzhJTuuk89Mze
         SZlEvseTjb/5e71OPAju6hGrQFrHt/O1qN/suNFtz+wVEitStvlaT9I2uLIBgh3qbZA9
         OnVmxdtTWS/lHUVh27z+CkNYCt+HpSXYehg4D+6scAAkH5DD3jJFg6gG7F6vIoVXLKr0
         XkobZIwus5W4/ew9oUIE0/yrsy7TsxrBfPwy6XHnI51qUOOYbEuoq7TimCMi3pW3+pkf
         +vkB1HfUHcM+DJvI5zB64gd/XvhRX2C5sG4ofjOQ4caoIfBYNuv1S3JcmCswuK3hiHiL
         2Q4w==
X-Forwarded-Encrypted: i=1; AL+hErF3a5Kh9rcQFuK23fTE2xP1Gp1BeekV2KaHOX3LjiypqdgxKObpd/i0so79ati3LIKir1j7iSlu9aCwod5Awp4D@lists.infradead.org
X-Gm-Message-State: APuU4Z+siZbvUsr/QJCQaAGa+4sjMc/IAGS1aYa0hpox6Yr8mxE9DDAW
	xaLrFEmfvFBmYkmmGQY7vGu4ozPEpwMgDhfv44jrQUGJcjQRQyButGQSt+RTMLhlMbi0aGqaBYj
	6R85nSkVADNOJdmYdA4jgIM1LUC1slcqgG5YY/+DfSfiETetV6ni8oCyT4Y3b7KGhkTRtRWRGQ3
	62hA==
X-Gm-Gg: AZFdTZdxQlGcQYa5yiL9vWaSak1tVtyGthopLrZLuqGU1sJ01qz5ocJTmeUaG9UVyIM
	qrf0mtR3pBvuvlRoI5GoVPYoQuNVTZnmlwvMNOelPdDmA2jSkXbXo00scJ0loJSAbvZmdsqwObd
	mfRE6P3m3mD/qv8ufX4FOlHQAxkg914FjuRDqiwM1ELthiRK0jafhC0UIR2G3SadU1lN6q+9vmm
	hMwPOt/D3berrnzKSAXor2saZH4Mb+Ki5uhNk0fTQ94JtQsziKKKtq3zxSrMjiiA1zY09dCgEeU
	AffkJ7smhFAGApV8ZrfxVkJLux2gT3xGodVknxt9s8pBsEVse6+ooGfQ3y0EOAHviYG0UonBu2D
	COUCNC9V17VTNdlhnGHG5myTbkBxoN70omLAkZiTv3z27XVmSRBqGPZ/kw5kPcO2vtv258fY=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534605085a.3.1796040565347;
        Mon, 30 Nov 2026 04:09:25 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5534597585a.3.1796040564784;
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1206494866b.6.2026.11.30.04.09.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:09:24 -0800 (PST)
Message-ID: <34fd1f24-0bc8-4b72-9544-ec4d74312232@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:09:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
 <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
 <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130103715.791471-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX4/qdM7Y3PW5J
 umf1+DoQGd9FfbnCStF3ibYEs53VDamD4ZcdKC6M/U8pGciWHbWdoePu4A3kpmNz+zH6wSkjVgW
 Mjf9kiPbvhWIQ+0vskYbHfd2dPEKO1+3J5f5uczNFcWE9RXNn+aqHmdyxzjaRtXxvBxWJl3TucT
 gwkxvLcurkkzctSC9GsFk0C1pKnQdM/ct9chocPqp/PbvAQjad7bk98rYdKepw09A8wm0Ac7QQW
 NoRVSrszO3mQl+jLVE5ppz1j1OZk8Pfdg9VYGSF2I6/+SaewwXS5B+DZGvBC9UEqBzAXhUutYtO
 1CmWMs4jVZ2uFn5DMdh1UR3lUfIELaeUDPmlA/peUZ6fJlt4I/lIZGosCsaYEVbktwvLa+keRn3
 mSIoF8kGYF9w15zfK8YE/AwNx5UGAGJoCxwC9BNaXwm+82wVNUfkZpswhCd+AUj7py2sXG7Cufj
 Y7NWRrD37D16bM8fl+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8noIyO27uWuf
 W7HKnpS1ygsBdbYIvirCQutrRAN1gUTxkzUlXky8Y+kIiEpsFYuCXQ6PpWc/xFynYiGzB9V17L/
 VgamznpkvGw8xu+cwV0r2rp8ayfkFCU=
X-Proofpoint-ORIG-GUID: Z_Kv-eJs9sV81jBauFKIAhhJdnknbOvI
X-Proofpoint-GUID: Z_Kv-eJs9sV81jBauFKIAhhJdnknbOvI
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d6776 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=jk2iGotJ2Xi8wipvegsA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_040927_412113_E9357CE2 
X-CRM114-Status: GOOD (  18.66  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 11:37 AM, Stanislav Aleksandrov wrote:
> On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
>> Do we know if all of these revisions shipped in production?
> 
> 1. The vendor firmware has r00-r22 and r25 devicetree overlays.
>    The bootloader selects the highest one that is not above
>    the board id.
> 2. My headset was bought very early. Its board id is 24, so r22 is
>    selected.
> 3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
>    about half a year after the headset release.
> 
> So, I assume that only two versions of the headset were sold: the
> initial one with the Sony panels (rev22 overlay) and rev25 with the
> Samsung panels. I do not have a rev25 headset to confirm it.

OK then it indeed sounds like we should support both. Let's
split it up.

Konrad

