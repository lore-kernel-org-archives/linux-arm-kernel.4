Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F6E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o2W1FmDI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiWAIO4o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKECADR9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=; b=o2W1FmDI5TnHfl
	L8kICNX4cgRLVAjgm2lDTZx4YiSf6ne8QP7WAuhgkYI7Y+Jp/4DovjN/ZkLK9XPDdJ2oFDg/WkHSS
	tJEOFD3zw/nTElcdm8+zsB0M77yS8NAlm/LygDKi9nffNVoJ+ekoTojQEO+BPiwaGk2LNpMAkVvhw
	ecQcohurJERSO4B2NdjdNG+Z/zzXrZcbwfRnv6pfuuxr3i3vd64TbE+dKq0AkryeRJqW4z/omSelN
	snxhQcRl0SsHREhub9X5M3xKpcS4qZMi3DR5hqEU6FK8eUal3CHVQbh01NZNAm7saCVEAGOcxDeST
	ydUPX1fMXLHYrrwOwuag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU7J-00000001mC7-1kEk;
	Fri, 18 Dec 2026 09:19:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU7H-00000001mBR-0iVO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:19:08 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QAK32015587
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:19:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=; b=XiWAIO4oKoRoCf6G
	q2Hw7kUz16rTbs9KdV83ImoylRz5vplV4VToEkEMtD8/bW5tf5/+dm0BLgQkeov3
	Ahq3PjO4pFzS+jdy3iLv2GWSUwd8SST9d3qmd6nqktt/HHlYmnMEYvCS3uilPhje
	xqLpJa9NhBGfySBM20ezxuX0uMLuUrki6HZ1qUIVsZtvly5z+eH6XVVPphkkiE7X
	g+MfQJr7G9ya6Ha+8D0CaAnNtBqgcKbuRNIDrieBGs2ID0EpTdUSPlE7aCBqTLZ3
	Mnx4CV9ECzGEXuxo6qXL+qLaWmyU1yJ58aEkrMP1h6zXt8JD6Ohb1f0kFzt6SZF0
	xhI6Bg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aawxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:19:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so2767321cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585545; x=1798190345; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=cKECADR9LMpfcALkYbG41Qng15BuMHhnFddcwHX5HllM8kpdmMG56Xb96bDpbPA4cy
         kCp92cspLDwmwj3yCer1ukzhU4hzbdTjnLZpaaDwA4+QQKfnmB1xg+mfLbgmjB3/JW9O
         JgEhxE6hXezFi9IcgMdprEshEN6TGrlkps0mdvLnhyI/ePLT62vM7ouYDwLFTzGDBRq8
         BKUrfUlrm8HkAKnDjmt3akgg+0a2jWIrB7OLTN/GOsHugDTWyWJbodCsFSrWwlu4Zc1v
         oJt4cflS9AM4JiaXx+ka6AMsg5MROY4nvDwKBLUQxFgepgkeE+KtKoBSAZKYHKlNHIQF
         0FpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585545; x=1798190345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=dL3yS2L4qz1wo0EdRI+MI2+Owvvp8pHouuUcSol9rOnv/X8vUOgsPcG3w8vu5rLjvX
         rq+PNq/cE9oRk19351nGHuH6YxFN2XRk0Rm6HtgYWaldE6p3JQCAvNzNoRmDu7BvaF9n
         1aUxkISqp9L7dVX+MEfLhU3ull42CyRWCStEwt3MEAyIKlgnHdtDUHdhAnliDQ+Ap8kX
         To+x19FS9bwMGxr6IJ8g60hfOUQouMuyeF2jisqVV/UGtqI5jkmHQDFG7itL3AdBaPaK
         ZX+Ryj3U/C2uYcXfPt7yMuAbjoUmM2A4/bFyGc5DDi+Vq2y+iVKDeQpcQbDYuwiYyhER
         e3WQ==
X-Forwarded-Encrypted: i=1; AL+hErEx5M19/0w5HmQwKqvui1nFO3vKuMVn9WOeJqkmf+1NBsX6UDu8KlSEL9y8ir5/hi52CbQL1a4J4pthZKmVpgg3@lists.infradead.org
X-Gm-Message-State: AB4q+uGXLAJsnKhbSmDeSS7OZGzLJydwGMqFMXCGcCR6MMDOpLppjNKs
	St0D+pFuGJ/W9N8A4nzEnqYiBS7LEIoGD/0JwHM8wicR77lZ5kzFfVlvxrfbe3/0NTdkPNCS9fC
	UGah5bkMF0/x+GnMqTbJhwKRlXjHwAa7C88al8w7gWwrpkV4zO33dODbolQdAUWbFis3n6GkksS
	5qIw==
X-Gm-Gg: AZFdTZcVngOTYzXq5ovRHmxle1J7A9l/UL1Wnykm7BV+Z9DLl4NaprtoW//pd68GvUA
	SrZhAFTzKxrP+HHtSXwx1bK2D1J6ftPJ9Y/nxXbVDY6OCBGKgcnrvc994/AapcnAeorPghemZGs
	z3s/cQ1Y+IYetGu7qotcZTsPKJEwISu6RrghfVaIzmT4WokuArI9beBXaU8wah65xjpgUyUmoYp
	8UFqfYadBxcoUKq23GzuAzSrUElR7z3Ji9wO3ZGeEniI1K2yY1b9uWAV1G1SEB1mF0GxYLlg9YL
	5PUWQu2EtrgfBsvjslkbC4xPsEDsV+IOnXYq3F+48GAw0yxddrCMpj9B3nMIo2vyr1e0JlXa/Oi
	MIAKnVd9Dpavi9oVUGk2H+fGG7+CdtcU0/ASuJXfAU++mVRdjQ6x6zFMKpoP1hl7Pr/wo4k5a68
	a7lCtxJA==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176701cf.1.1797585545329;
        Fri, 18 Dec 2026 01:19:05 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176411cf.1.1797585544845;
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb19desm242812166b.37.2026.12.18.01.19.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Message-ID: <686a9d8b-598f-43c9-8a34-e86a453fb9c2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:19:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 03/11] thunderbolt: Encapsulate router device type
 checks in switch.c
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24fa8a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=mpaa-ttXAAAA:8 a=nUA600qFW2n1PCYsR7EA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+yssljbpXPgo
 77HpjNSUHR1xtUPvlwJ+cE1EFCblx8fVdzSFq0DK+iOcnZNFtW/fKz4G+TqaO4ocFEoWvpBrHb0
 ZeJgKFgV1DDm45vRgDjYPcXgLmhke8A=
X-Proofpoint-GUID: meD5RTRAjFK6Y-oGjRCQqH9p3mbYCH0N
X-Proofpoint-ORIG-GUID: meD5RTRAjFK6Y-oGjRCQqH9p3mbYCH0N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX3zFHsxz+srMA
 u1xpVvVQLwO4DncLFyG53p+mYw+pr3Rsq276/UcP80ZaZcoIRIRu3oy3+cAVu4RO6nr+6aV+TvL
 +fU/T8mCbbw5XQ5zE+VKvE8RoOk6fbNvllvSi8N2o9INMOsiaTCSi1HuK7TuKt728n26qJf75vh
 gv6RRo33m0uZ3+wcUDVHOkYx2CaPv6BVguu8BtAaih0OfwvyWjuxLUcA50aOMQ5vQq5bGcVYK2H
 2s2h+gsclRjIDBDEgKyl8PmWgH2ZlG6WOpxir3AFmJbukMbkgnNqnZl7aN8gA3BETAf/iAGW6ER
 hBzsaZRhNLusQaj7Ra6uLkQZMUGaEhGTu68YlgMhoyuHnkxiZW6NJzdJJTs12RXL64gPtI827OZ
 Hq+aOVepYkOedasCWg8mdc8LwcWbNjBsCjEapEDoTZDbYJ/ahWyd2D7leXRgRV/Mus+r2fq1CXn
 8Xc7COux+w4cZTAeT3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011907_335497_BDE109F6 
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, tb_is_switch() and tb_to_switch() are inline functions in
> tb.h that directly inspect dev->type == &tb_switch_type. In addition,
> pci.c has an open-coded child router lookup in
> icl_nhi_is_device_connected() that calls tb_is_switch().
> 
> This directly exposes the internal struct device_type tb_switch_type to
> outside files. In preparation for modularizing PCIe NHI and ICM support
> into a separate module, make tb_switch_type static, and remove it from
> tb.h.
> 
> In addition, move the child device check from pci.c to switch.c as
> tb_switch_has_children(), and also account for connected XDomains.
> Without checking for XDomains, icl_nhi_suspend() would incorrectly assume
> no device is connected and force-power down the controller during suspend,
> breaking active peer-to-peer XDomain networking connections.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

My LLM points out that acpi.c still refers to tb_switch_type:

static struct acpi_dev_type tb_switch_acpi_dev_type = {
        .dev_type = &tb_switch_type,
        .find_companion = tb_acpi_switch_find_companion,
};

- this came around in November, are you on a recent base?

Konrad

