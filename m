Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A200606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LiXivR1s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kyuy0jZ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=LiXivR1s2cvaBb
	CEXlWASyLNjgWOVyU6j+yMQU8vPynKt0IK3oE2MvRuYj6bns25cWBlUI1aKFfxpZIZJ5cGy0pDxy8
	8G9+PF6XGwgO1zsBTO4mOrtytTusgKycTIB9/Req7+7UKwTEeH7bpPE8diOdhyU/DVAXkvHMq4Qgq
	jeHEltjue4Lrz5XxBX5dJV8eNMdKBH1n8HMopRp52aCEt05TqRSkpZ0oSqVeBFQ2kpMhteGkvWDj8
	qTjZYKmgJBNLnlSTSp9Hc4p38PCRzetB8+acEsbq4WUL1YX19QjVO0Q29K0C/G6ffW5ldxiy8o17F
	AM1JQJ4Kn0BmBrBijOGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU4s-00000001lie-0t9S;
	Fri, 18 Dec 2026 09:16:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU4L-00000001lg1-2yid
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:16:16 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0Vl923019
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=lI3m+g7m50wVZBE6
	OBWI3bfzwNT9e6PxsT0pD2HmBKmtTKQxgTt/wntTvJAr8KHCW5jazTzl2BZv5EN6
	NFJYBzX6Ey87AuROINXaq5ju/Zi/lZuLs/6+diKwMFsV9K+4lh91uqjxvhuIzeFB
	ES/lSABiUPhjhNi2eBTVruOsCmh8TiOiLfCrXbeMKc754jLhRkT6shexFj8FRoQl
	kTxigOX3gAzmpsLMoQrzf8gKnV2hxW+GqhnBdXtfxflfdU57Tvlvm/6juiIwOyza
	lChlD8KCsY9v3tB0wgJT2FIhjQ6fFl4sk0tkHfjBoz4zekRS3Yt5kx52n0vIS0Zk
	fkEJvA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htv00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:16:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560625bfc31so307371cf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585364; x=1798190164; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=Kyuy0jZ9qYXFJ89iYmBsGtsMSsFNGzyTY2dgeWY6mGvBVN54w6tfemk0JkikNuwmAb
         xDGQBZ53mEJ7Ap6gtfKajXodMYL2GvP55JE40sWGJwz4to7u/EwIcHJ+z9kxEwfaMGpz
         HoAfig03mp+SfmscxxawjZ5+ZWFmIXZ1IGGl26irwWLEfsWdlM+C5lxMB8s30hv2korh
         Tp98SXMdLxXP4W2gTdEyY9YO7wKPfS+FSp4SR3RRWHPXdu6yweEmpecTNUA6C4UVPPgQ
         SGHsZRIgu67k6s1RFCNW5Ex7nrtA7MTkxson6qATQh0uunTJFnF9+OZBm4BuGBeCZXpa
         nHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585364; x=1798190164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=X+T6+tHeWhUr95+5GL43QsYfhc57v+bQMNBb5B2TgIvTvqYh5D/bDfsTuDC46ICdKU
         3htrfsb0g+TekbWue6EqZ4R42EzWWxHf0VZy0SgIsCqdyCnOWMTfE9zigl2/51KUlCcU
         g1gKiFHMbnvRxipE76HJlNWgRrLzJyM9VEwIk2HHJHCqYj2cL11g/dCVijuM4AV4enlV
         oYDHLVhG9C+808Dk3ik+rrrcfcST1ENvwolhyC21DUvsbNPCFitD4ErTpNY3PwXQ1FYC
         b67anX51sCZkF4QEeJLTD0BucbRoGLjjRMGH4fHFjcA8T3Y57m59mERQEkddyksxfYNS
         h06w==
X-Forwarded-Encrypted: i=1; AL+hErGZV6VPA7VV9YwXEk74ZJNgwmO/lyA8ac/DKYQrRFtnN0wVLryTsUY8+E21pw8aMpHMqx2n2yQ1SrHowfWu6Yeo@lists.infradead.org
X-Gm-Message-State: AB4q+uFH9FxYmfh8D4rqTnNFk0bF584IowcuY44/lSn4BCtCvfZOGb2S
	hqkwU9YymtiSEb5KfglVIpxmmwoHeItWT6C5m8x/o4orKZaZURln/+Fg0eNenZ7bEs6q3faOSQn
	BcnZVSnCBCzVUsKaN04tEN0VDBFECpvyg56OHwzF+qiaXEeu6Ck0mb+nORJpRVih+L5Bl0M1XFm
	3tqQ==
X-Gm-Gg: AZFdTZfqzxqJ6YG+l+vwXoY7fFYE+3T0na5MlYtrPHXV2o92lSe8FDsDZGAqwUpxfp8
	KrgPn7oIDY1ZTQSrH+jG3vPmic+N8ZIftEwiDXFttr6YoB7tX6JA+ozktMD6qSlMBFzcyWa4ZD/
	eo4qoYeiNh5RoX993EWfHggU8TAnIjjOVuGchULYfoZoOnwa2OE6HfJ8mPnVVggGNhWPtjhuDfn
	IChyqYhUkSHU5vnbNXEUmbL0GmhgEadjG3hZkhFF+ZkL3q24yeEo/hrwInK9Oy2RVvO5C23DCeV
	M5rjZmpBQ5xub/fcjH/FAX17dughSOxfp9ZU7pXUT+w4u2BuqVyD7rW7QCEZhYg7FVgNwi0MQdh
	zW8u0QLF6jr4ux9N8nplPwUCBucDoAYRjqAd6BDhGTbq+2jC2SnfgKgUeAd7V9vY13QJT1tJUB0
	CPVJ2YuA==
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482381cf.2.1797585364243;
        Fri, 18 Dec 2026 01:16:04 -0800 (PST)
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482011cf.2.1797585363829;
        Fri, 18 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1457104a12.32.2026.12.18.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:15:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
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
 <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24f9d5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=tT3uqtBeoT4Dnah8c6wA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: x4jB0wyExvpev2-OsYpJnT1oJJ57FnMW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX/mrFJe5esqgJ
 tOh3euz/vQ3UGj8S4MOLm/cBsoUkc7t1+C7lpHQwCYTJUYGQW8eSa/cvF5T92JC3QBOEUA6/VDq
 WD5TywFYAB8kA3N3fsr6Bh1yC7DxGr/D0TgJoKvaG8zA5Il0gaepaWGpSjWdBkCa828WOo0xFV4
 VcfJmGfdwYLPVEt+M9lpKLriiEDQq89koELm6IfUuvIIEA+yXvs+ZUY4TpQ98E4eQsRHJrpjOBL
 09tIhsrY4pO6/jPjwi/C/GpM9/pCZw/+n6nVdc1J5gALESbq7ePv+kAQnbQ6nVhHY8biTYKUZ4Y
 EWIdGCWMt+7BXEJ7LMD0VEQerfehj+Rj1t65tDDEz8IQxalHj2MT1wktm2rwOiF4p4ttB0FoiSn
 G0cbz9CjkpcRtHkCB1A+/H85fsEHhlueDzojxaWiY+qGXfr1djW1BkVeSwT9H1pGA2wLvhntvqB
 RJpMej4u8myu2Hd1fbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX5ESiLhBx39lp
 1KFHMwL6y26HTO2ZhSQCLsHFThwkTkgAYl7uqC0EgSutPQce6ojA6ySw2mBIg4Hmpk7zoJ8zHXZ
 n5SxZtXTeB0iCqgw/fdawi//BUpA2Uk=
X-Proofpoint-GUID: x4jB0wyExvpev2-OsYpJnT1oJJ57FnMW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011614_474711_D11E3FEF 
X-CRM114-Status: GOOD (  15.04  )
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
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in
> nhi.h, and requiring struct tb_nhi_ops to provide an .init_interrupts
> hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       "thunderbolt", nhi);
> +		if (res)
> +			return res;

Nit: this is now silent

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad


