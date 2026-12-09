Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF88606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wivPGmcG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNWFhkF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=wivPGmcGAfAYNT
	lQnI/5iPZ9OAXoUFwCXDRJABEP9L6v23zdbsOFo3c0arIQHpRaH5+erkXUFgwxbigYR5XWv7D3kvz
	oOR0e1FkkU7F4c0iEhPcnnFzB5b3+NwLHIz93chSTI7YPysfR7busxHBVoqFTx+16TWsZJmv7U3my
	OWv+JEU/ndCxquiBgtYCK0ajjpPXZ7eLPePVoVoeajOkk+QK9P1aBI4xTWiKEnUFyFnqLP8hgLfR+
	LWGyfJ5yYY9tukv21zDbUhUmtZPpIavfDJXJfA+eAfqGWxhnhSMY2jMfaOQszkng6OoqCodqe0E/6
	Kd6TiVDWN3ApRvvI6cEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDsm-0000000BM8s-1gRW;
	Wed, 09 Dec 2026 09:22:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDsi-0000000BM7E-2Jao
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:22:39 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFde1011761
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:22:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=GpTxfXKD67VOqqe6
	OLYYlxSeqorQtPWCteXTfEXghPhy+zCDM2UZzqUUzX7Nx+gnHmymNrFfW89owcMr
	qzHdATGp3RrxSr6NT+Ry5hrwWnCGwomQQRdMGoz5bCaMHDdVo22qm/9WBdbitDCf
	U19dHRqGpW+sGohKBax9INq7ZphSIlvlQP9tsQcw05S82i5P5PKZlqZRl9IjqrPG
	vj0cFTKsAkkSDq0U31D6n54CuvTccF5AzDtv1kC7yHuuWxWhspmGjo/46YHzBb6l
	p50IWNUgQii55pcTYdud4wscdMiUKwVk9Kk0Lvej2TCGoezcY+uXopsx51gRB3PF
	jkSyug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresan0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:22:36 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so2002151cf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808155; x=1797412955; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=cNWFhkF9w7ymlMWIea8Xs3ph4s3LKH4mmHO93a112A+E4WBerNdZAGT0cdgR2XxXgI
         4Bl37y8pMLaYTpvS+IMk/I6N0Ro+Ck0xE75Q72+2pnAzR4nz/Peydb4gubSxtnMd9Exm
         JJZnfb5GQArV6rgyulO8UZi6fedSM8ab7dRrASSQ1wFE4zBhtfGfoFFEBmEMLtAnGdVC
         hyuLuxHWHm7AWWgngyk3CLoTvOwiH0Q601jalG7BwYGDWBym9VEzxR5CtECcUUBKkpQG
         zZzra0kHi9nAnGm4xLVfXPFhXGgojqDOOUxnlBSGUFCi8kzQmHz4MR4WpEBbFhKgCCRT
         WX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808155; x=1797412955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=iLeX6VrrrfI+pDAf4JqdMr/Qawvi908NLwgHqkHXjnVPWHl6nyDIx7oSnj2j5qxWIj
         UfSioaCixA2j5Eoq8sFiEAm9+83iJ1hbVw7HxNmPjSEJ8d/eIDpzH7EzNbGJRKpdNk1J
         lLqWRIawHleJ6V+QLpgpgpmxukY5ak/Ja7+9toBls7FHVnSYdqjVJoUHmQ6MYY4tpv/b
         rkTe+2srS3MICO1oBD2a0v08xHE/su9mXSwYHH86l4Ya0haKTypRmkKBKu+Zm9PPwpg8
         +2xFX0J5iu04jyXIayaQqAvBMqv9g3hWsQdwFDu1KjKcJM6Glwtkdmy6NSXal3Tawrjb
         5bMQ==
X-Forwarded-Encrypted: i=1; AL+hErFIAz+vMvFHJSHJbaFld/DRAFvjvzkUSA9ny8njqQ1q868yTBEj8L598E+/Bh/nrDHZbNyWE2NuXd/1Oy3aV+yD@lists.infradead.org
X-Gm-Message-State: APuU4Z8B3BefzgTUDxGewO693/v7QEFyG53JmFwUL7icUo8mX9dS+qcc
	qm9acpUN6X5L9YQMvZ7qjJx6hR5e5f92nb9l0QNfUzv5hkBqGoEU3AztOJV7U4PJra49t8jUhfR
	C+f8Yo4Ycj4vwgn23SQaxEyz8TqsHysjrDFoLIiVwdBUsaTQcu20Stva+eMjGa9KuaKPzzRNzRq
	8thA==
X-Gm-Gg: AZFdTZfNoFR+ozHZxDn4sKeO/A7WttFzHKldSpjHVQowOONMXNYBKvRGYKFAAk5Kw9w
	So1fknNgHEvqpq7kogFXZjlXcXFO42Z5ExTmS48XaOYRPlN0iNiM1WId8zkXwGpWseWyB1gqo4D
	bef4DxENiVu2Vnp2RsIrSoE4KPv5pIOu3lF3C0jRnAFpeRLhz1CZiyciulXPQp42wn8RmbKBwaZ
	u18F/+egW0K4HilihAuT5lR036/AWgngL2FdY1o44Qm5ZBD6/ZrWayWFLFgR1WoFfSfv62IAFy5
	Xl7E0BbjVRduRiDxpLy9cBDZ2UdZ9v3AYmSevzcCUEnU47PKTNFsq9q2ppGPJYhOhV8KuwY25Q4
	rwAMArCmMq7/oqMy2COQqsQtkU1jfIW0hr9NqXDsIvfJAIWB6sFaEvxY13bRj+rOoR9zFlw==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787571cf.1.1796808154953;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787331cf.1.1796808154480;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm61939666b.37.2026.12.09.01.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:22:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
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
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8tzv8DAOc4Cd
 w4/MGbatXpLNCLe8Neq7sMwHzZmw9NS2QhXo2Ds9F9DsVWhcJtQ/yWr41Joe4Ad48DK7X9nfcLi
 3AEeS1N4p+yLsqbYHuArt69KCxh0u0M=
X-Proofpoint-ORIG-GUID: kRMNQq8OcKubYbtfDHRll-d0mBKFcx4k
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191ddc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=bf3effRWAj9pZz7wnkcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX+/ZU6YDJOIjh
 WmuIBam1DJdTYC4kExHgT9rRir8jajdOwaTFgIkQwDleaBL78QXZ1A6vo1qhQAu6z/JnEjoqUqk
 moTm/2gbLUStN9ppI4Xo2ec/SAtvp66UHMkQZxbltBNc27GimsyFR+KRY2ByyeimGXtyiN6KiJu
 h+U4OBib8ZoOLYal7oShi7QX4Gbt8uwwkUtrCoKH8odSpCP/7IafR6/ZfEIxVNXj6ZfwWrJdTYk
 OKhfNbkKPvNFIJN4mPfioU/daxnx1vybGSzYV2mgfflvAh0Ak4cukCFzOo5uUsqIGvvm/rykUDw
 XALg8VL+keNnbpDP5Ik0KQysQ0LVpljiL9vnodWKMmGSpn0c4RFZX54hpLOSzuF7WSIco4Wmls2
 e8JAH2h4+tW9X8c2HAaZWnRLenK6Z+/HckDRB2TwSMdRgkAY0/4m2wFkdkgdkE9TdLY5Sfu3b3T
 2JT7NeZCUlN/P0H2aaw==
X-Proofpoint-GUID: kRMNQq8OcKubYbtfDHRll-d0mBKFcx4k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012236_601104_88768725 
X-CRM114-Status: GOOD (  17.15  )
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
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in nhi.h,
> and requiring struct tb_nhi_ops to provide an .init_interrupts hook.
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

>  	/* In case someone left them on. */
>  	nhi_disable_interrupts(nhi);
>  
> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       dev_name(dev), nhi);

This renames the IRQ (which is fine I suppose, but it's an
unmentioned change)

> +		if (res) {
> +			nhi->irq = 0;
> +			goto err;

Sashiko warns this does a nhi_shutdown() before init()

Otherwise this lgtm

Konrad

