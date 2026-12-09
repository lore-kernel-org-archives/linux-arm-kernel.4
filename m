Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD23D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VH2stOPp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+z0+gh4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=VH2stOPpidMw0I
	Dd/6MWZV0+/E3GBsT1uswJgxy15lFoUOXzW6L5PQdwK7X352s+8EGvPWUCQctRqmQj0Y40fscz5t0
	07/ke4+hYDGnWXyN3nMuZ15s0Z5Zk/7At3/BjXrlD7LCwYRd5mjcCvxaLPi9d4/0CS7/gpO6s88j2
	AUHhgyRlg+q+z05oKnO390qUrFF1Ff4DK1fE107VRv3anJhUIyjOWAeDj+tF79Ewa6vok39aeO4K5
	ck1+dHpF6+3eSkyjnZQrMpWzLPBaehIdZ3uJqArbkKMenCO+yB3/sRcbeACQ3/xZ7HLEiQNT58QVU
	2PxoNG9ETUAaMW2Cm4Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8p-0000000BQDy-33RX;
	Wed, 09 Dec 2026 09:39:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8d-0000000BQAz-3RRt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:39:14 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFmI1011786
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=N6fTfh1xurnOeY4s
	aiF4az0SCq0ByoXqawwzA+KgRCx5LFbfYrCKD8TNTezsSpS0suwqw839ekkdAFlV
	++Me+Yzs8tMmIf/8pVaWacGxo3rByTTTOVeC7ul+xDoBE+9TNSW57ADV29SyxVCZ
	u1L3FgPCrRgaOwl6rbxOgCzHIAiMT6+GqyuJurhldQKbtXlrOzE6o40WWgBB8uIv
	vaTazsoF6L9UYJHAlhK6u15knqQvu5jr0457WdX4///511lLDJRbZADgRoEfJ5Wv
	b4xSqIhN5J3d6kpf/Nk2yN3GbUYnF8a/a8mgjTSQ5GFFcxMJbSydY5pp9KauiM2Y
	4dJVHA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresaqfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:39:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so1474741cf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809142; x=1797413942; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=C+z0+gh4TXwtK0CQtxAkJjTW+DQOSW0LnZ1tpuUhF73+LxQy8K1VyprTD8TmpJ6+DJ
         3IPfekWG78kPJvzh65apCSo0hMobaTeJHbKDIq+wXiIYns793euVOIFQu1Dirqf06ieC
         EPTLXyyRenW+/4F9kZmbQRckZ/rE2Qb4wDqvFNMV5WZFXoCGzEmuObkVQkbLLTav5yq5
         0VeWsL+K0RZCRnSF6CA9cXPl0IXmhQUEqz++2ixyirzkJmn/ognChpQyDTn1TjIIpTHr
         kWAPYLT8M9tKChifShzxYcbm9BclGe+q0ZjnYGcBvcSstRhLMei0hQBhqOlsquC1pybW
         c41A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809142; x=1797413942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=CXiABgXG9m/lxuUfcTNsjZmdG5iFv9s3n9nYSHLixDig3SDXn6Psxhw8xPRfbmzEV7
         9x1hx9EcEci1Aqs/wy3NSTZA55SCUM/04O/QUAj0GAS6kS7Met+F/xTOgquFaiwy3IXg
         GkBAaJd1Rvq9qr+bRsIU0T3py3fvqnm7AjCPOss9mx+a1wmAglxj8fASEATqBXe+hXLt
         dK7PzZqYMwWPraAEnixh5P+WN9XYNFQ3x91+coV04QfTQUHYLOeXGDkSFEjYAEQonxD/
         72xPord063/PqivL71+FWUKDuByjkrLaTvu/iZ+xp9tMzGia0WCNaOKJecvLVuzUptXJ
         8BVw==
X-Forwarded-Encrypted: i=1; AL+hErHkQqq/ILBe3VftEuFh6rxR92O4axLSSaeMcBP38xaPCYS9XlBa1Fd8KNp9cLIlpbnlAuduanj0bH9lzXMu89Xy@lists.infradead.org
X-Gm-Message-State: APuU4Z+6ZTYK6LjXUzp40vrSOFOoN2LQ3byr7hdTV6TF0Qo2+dwMDuIP
	9JzEL1/0N1ZZmn5rhxlr8lB0wp8GkrKl/Yxmwg5N+dlSSJ3rO2Y1ul699Fy60jxAyhJWkMJ1qCI
	aqrfIOizP7IXffSRtBnTFD89LvRBQDE8R0HxDcp7htfzfZSWxY2x3cO22NOubtzUPtA0Rw+aup9
	GFXA==
X-Gm-Gg: AZFdTZehbMKe7MBIxnj4ShBq/szcCjvCycZvE7e1OfEWehAY1RQRgh3QLWZt5gFtF9c
	6FaTt/8e+owGs4hdwujYWQPI4ayfA2CXPKUJWZ3O6r2AowxztwagXy0JzJKP+567LmsG1BRGaPC
	tMUpNhLyrxMjUwlisJMmZpGGNeKLdFMSHquZtm7XxgWbi23CYGga0rOfmhemR/N2E10qcYiMsCP
	rGXehrrKrvS6L8sZet5SRMU7c9W8tk0TzZsz8JJVoRxkU4RBLh7DAXvOzMY4BnP5FMVNYpHA/64
	/KQj7f6AhoFBNVAyfU007D2JhRxL0cfYTP4+sJFajbRA4s8YwgNt6zDCwTHHn+h5xJGH03xBmIx
	aWI3K6j1CgtSxcl4jBC+xey9OyOZJMe15xoIBbH4r2cvXCo/zHk0FpmgFQajFsnlrL5SVhg==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628321cf.2.1796809142040;
        Wed, 09 Dec 2026 01:39:02 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628031cf.2.1796809141374;
        Wed, 09 Dec 2026 01:39:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm64833966b.87.2026.12.09.01.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:39:00 -0800 (PST)
Message-ID: <f89acfdf-717b-443d-8169-acd0be52aa42@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:38:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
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
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX6NWYO1UW1arg
 N4MrJdLmQ58KA0OSfxM7/EMHVkzW4KwEqTxCRkr7k8c8i/Kpq7Ad1Z6sSCbb7/k6PzcXFblmVJx
 ZWNqrsvyfZWOyukKqsZEKtzXB4wS4yY=
X-Proofpoint-ORIG-GUID: qofB48-0_9LLbivQsIFrXWbhClS-No2Z
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1921b7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=RrsV2TEJT9L6CySx8DMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXx9EqD+/xTS7z
 Ur9tca/kCfkF8rdzTiSPVyb9Fm3mgdkX2cLEHSQYCnMFsOW09uejKYvNyMEb7P9Wmtk0+Vqomod
 HVdsLHEW+M7w1Ts/AwYaoXJ/T05jFKDl8iUVnNkmcCh4f3an/wphNyRDnFscZSphDU8NhBjGryZ
 XObUhXwjHYpBH8qQZDr181GZ+7bs5YGpjPuRhIslhSBP5vqOy59Jc4Gb5sJtyja+l4nLhPSxWVc
 qbXjGJ1LP+K3RAh4Vl4QcHY1JlhiLzIPd41PZHVnHe0lXS59P/jXkwYl8hgZmavaD6jKJs5Js9q
 Yd0Nx3CTzFrOUCg3DQRxHRp3PF7a9HLeCOcPcHFAqx07TiCcbk6BUITyzjP/RLiRR7MbTnlYKy9
 aFP+nOwMDqiYTvJEtDHNCUlurNperDXUw4oG0+wStVis8svCM8wB8G0OK+YRspXhEBs9rPC2N3j
 PxZRYT8Yu7juWyUvYQQ==
X-Proofpoint-GUID: qofB48-0_9LLbivQsIFrXWbhClS-No2Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013903_873513_2790E347 
X-CRM114-Status: GOOD (  16.07  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

