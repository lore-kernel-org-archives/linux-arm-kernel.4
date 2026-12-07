Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wjqatdxn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M02FCqrD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZTABBCvG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=; b=wjqatdxnts67ex
	QkEZeG93QPl5wd5z7z9wMi0eYigAHRQj4DkvZoyplcNWuqvRTY6PD7t5F1sCuwyzzowz9ASa5z1v2
	wJsiVMM13wluaa897YJtukPVTLXqFNkXyED7/G82Ah4hX4pFq3vxCqrnQ4DFTyd7gkrmoRu4O0ipe
	o5fPJDaNN78RV/wgc/7DmTpTCOQV/befOKvc17GYwbH4yqZ2Ahe77bozh4fX4TvTlM7Vkt5Lh7ZEO
	hzYwxXxyKgjNZZlteaI8QUcdAFYgMMO+RqbY0noqfFkxAK5SXVMzMi0vinDdrEBClKqoxonoTbCSZ
	WXMep6gGHfcHNYvWDaSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAp-00000005gom-18AV;
	Mon, 07 Dec 2026 12:50:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAf-00000005gcL-0oh0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:50:22 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjPLD3090600
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:50:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=; b=M02FCqrDr2n18+z1
	0mqe4ZkcuovSqMlz9gPxNPoZ0X1sunCCwy6P0opBZEJzx2PCdfHYesC3JiLjz/DT
	PJSCsYKjqkyByBl6o/5R1TbkR8PofPKjt9PCN1kz6LSO19GfMkGbA0O6EnUemJGU
	NCRQPRss5ELuxETEqYE9iCDDW2io8nTTpOOHOkt6nrHgcRH+U1yldquLYsiNDXdc
	ay8Xw3iLjsr8xwU4IUO2UtTCO79wdTwh2Y54C8cawjIbEAvW30SdLxTB98RKGMfZ
	pvraNZ1thcHMMAnf5fJUEOSHI63zzbh+bHdHnZ1wM6Fn5N63Qy5qwqBVoKgPZ7cR
	U3fVjg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:50:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso7053441cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647813; x=1797252613; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=ZTABBCvGMXUwlmQQwrQoyShh8zjL6YvISdhaMjiw66GLEnDif+Ib63Hhnpi392hclI
         9kLzyP14z5KxsTDXgMAQMl4v60NGJ3RUVyHHNesOaiOxFW2zubqRS2cxuNSiZqOe/qXD
         Qaw5cjmuGapJWi9TqoIorp217Lq4kE3KVVNUpiL1aCfbwQVJXECkRTbVjpo+G7sShhlz
         kpK4cEM0I7mL0yCLccHv7JQRlCdtICsb//w5MgxnTe75afQOCxqL/18bEjDaWydEJPOq
         X+U1Xei+1NfvBPlU2F8EKrjga2VNqX/5XUuA7AxuXvgI7XJSXB+t5yO33MjzatI1++ee
         r7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647813; x=1797252613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VefGtCnqx0d/ZGhlftyzpfRWIbZL8vuODxlCPAUaIuo=;
        b=uekN70ZEJvaz5RUhU5UXsqTmTJvFoJbs/gn6WSWJTSnzqWuISrwUCjo88cdITxKyhT
         m3cYOXt9sAclebIyFpKtx7UtU8dHotpGP5xugdJDmNVZrhBZxlQH81hK51KkziYQxgRX
         Iyk6yCVnVLOZSiniPDjnHdlWzn1nlbapVs/9C7sEoYsM+mgSCCiyfOyh/NJQG8z3Hnfi
         JxVhHtJ1YKHq5gob1Lby6R+vT8TArPkaQTMsg4cTJbmOSAK3rUatcU841wE0gJnYrVo/
         dcUu8wwcZfUSDg7ZeOgCBzASN/GJM9XZk+waHbxxC9DxF7x2D1cO4dKo367rF3wf0tr3
         YbgA==
X-Forwarded-Encrypted: i=1; AL+hErFyw6g+12DvOvXQq2BBFUaRuFgly7GqWQBhqGxhYeO2iavQIPAQgcQjdQCWrqCDnxQiGMVCYoRRLVwo+LNcplna@lists.infradead.org
X-Gm-Message-State: APuU4Z/4AKYvy18z811B0kiaS9P3Uh2INIFoLrll0tZ13rK/528gx/MM
	V+u3rDpUtImpKQ5tddbJpIHpdDLLCsqgrgXw6aKiXB7JUDbx9Z3bK6Hnj/HxFL0+AtfpW9sN21O
	nEfDQLRfmSMR2Bue/Al+Wyb0RMsAGydqjB9p5FihMEyoY2tzCUSYvALQjsJayY5tJrPGVqCl0G6
	YXxA==
X-Gm-Gg: AZFdTZeO8y53tWPmDrLW6LO4VBz4nuKnrnCJNLKPnK6OiDUHn0LwXWBnvlAhBs0xjzA
	tZSpJxA2+0+eBz+sSlOgftt8dtTRiHGUukJcqpTIpIGU5KYTGYdpfDwR4x3C79CdVMPVnh/U65Q
	kndkyggyTfc3/sBkCEXIPWPt6SgEqU8tA834dv5tsH9gZGezbZRYmYu5FzuugOeG0VrTBfn6TXy
	jUyTCnV8oKkRM+AZx0TJSxB8HSpkwdecd7sZIgHdvsaE6zdQzNQKpEQOecRmv3BtQ0T3XZI0nK5
	XoH6AS906fO2WF12P58BNynGhWANgMlVuCVSbuwJp8EgsgryB6hAUld8Q2v/MTxdKe4a5/e1hOa
	Qs1P0omvTiNYpYPZnVW4UXwWmqykQfEU06nqZ5vb8GZHjNyFIjCHluQVB0XGzAs3Kv77x3Q==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258644485a.0.1796647812659;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1258639885a.0.1796647812187;
        Mon, 07 Dec 2026 04:50:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2d1asm3052127a12.9.2026.12.07.04.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:11 -0800 (PST)
Message-ID: <0b9ad0a7-7866-4add-8331-0510ea8f6f7f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v28 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-7-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX0C9OAHFSLq6B
 ALTrNmy16oc5CyPBjkiUIICFP0SqFVI47aYsH6epMtvMPgR2VfEba8MxGl0Llg6pRiqKI7zIotZ
 b/oG66wP9wFQw08BnHj92wU2do7+GCfhlsusB2hXUJViu31RRNl58ZQUkTncrfGq7RGg3IXWKLd
 o0Yzs3sDFVXVDgTGMs4XPRGP8YRBoTLSZLgrFym/8/Z2U1TUh2O3d+TYNS7tuUnTIsGG62i8oil
 ySCfIUywKgVFQBituT1c0ppNul1op+fKC+L7vsOa+bASL91hFNv4mh8oymzpbdr1Wj4s34gvbGh
 gajOIiDwGO2uhrj0s3yk0+JPEb3rrkrq0CXxaG56/e3RCDoy3u60dfbUx8da9e8lmRi4b1cX4On
 9fIyUnb2bDbj8YNgWuqUqbg5wviDt20wHKJHX1XAdz2lN/krOCzDvabtBieyafvzwGpPAshRuXu
 nYZDl7pUo6sBgZyjMXw==
X-Proofpoint-GUID: T8kV3SZiEVUfZ_NXTdt2Mk79D7oB4E7p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/DtBUXC4nzhH
 u+17FBLSL526TCWmvAGPGFqGeMT6jV4cKM5M4vLbVdq/9wXvZE+7A+IPdoxrM3AvnIxGD2/C4A6
 VIAKvkr3HGVWlOVsdO7PsvhnQw53MOw=
X-Proofpoint-ORIG-GUID: T8kV3SZiEVUfZ_NXTdt2Mk79D7oB4E7p
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab85 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045021_371165_EC210BC5 
X-CRM114-Status: GOOD (  14.84  )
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

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

