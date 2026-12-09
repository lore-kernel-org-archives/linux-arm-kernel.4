Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B24606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4SOQDr2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crq58tKg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=m4SOQDr2w7Fzdq
	iR6xqg/K0FUnxwvVDU4o32vn4B+So8uLx0xj9hy3kFpWCjP/aCVBL2/Di7ttj44eontvLarp5khND
	Y7YRhO3+leEmWaEXfDImm7Re6CFYLCFsCz/g9SpAP032C3IExFDjOHDimYPyauw1ZOURuGv910qWY
	8cBebe4i71wXOzWoNAvN5BRjZTDy26+YUPWF2ljvUct6CuRmfVjL0YH0awJ5T8VlqFlZFO59uV6jj
	9Zzxizrf0/mnZMpoE2cVbSBoK2sasWRaWbrDhR+GdnUNhQidgTU9jw0+pQ893elolBM0zvMNsTedT
	Li5TOTpjz6FXdWo83m6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE3p-0000000BPA4-1e72;
	Wed, 09 Dec 2026 09:34:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE2B-0000000BOm1-2Tlc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:33:15 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aIZA031137
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:32:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=kexDOGpyY7/fW6c3
	VcqZLP3Ah/x7cRIRHcGOYskloWNDRn6rnYHzzNriKLBAd9NUVdhkVU8mdXvo3OFt
	Nh4MQ0yCwsQzPfwiVvlhW3/gMz1eIr/H8kreFGVoPq45e4KjuU9i3LWY5Q5BFJAU
	WYkLRdN+Gb09wiWkHdDBayZ8JmNTfYZwg7xYoz5OT1xReju9KMFtM2Z9Ku9+95Y6
	A4drLDjwI//W393twN8L6STpZG+nGgbdxSvN0HPU1TtPc+Jl83dBd2uT4ZVRlmyD
	8bP9TmHKOmdMfJ/0lsZxp5C7jn/7xlh69wTXoMGaMYWfJGIt7fbWP9mbcMTCUcfw
	QwEoZg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2xqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:32:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so2018281cf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808742; x=1797413542; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=crq58tKgCwNDwPZHlE/YaEX0ZzzSnCz1HhzALiIj+qBspAWWl+m2cYPODeaakjo457
         anNqQw5b8wqNQjNmwCEUO3mBGqFMpjIpnPErQgeg6aH3VDgzQ9hdNdmn/GmuHQWSuujj
         io2CsZB1TXkoXw2qscpNYdzqDfcrmDE6bRz96C/YhaJ2d/W5GOHjv8KOnobb+4lxPo6Y
         S2EeHs/n6z/6CjcA/QOrjqMc9H16XtLK+H8Bools8q+kpjkDz5e8qJyX9Gd3LA4KMPgY
         lE5GImPc9h9U+f9M7nwOiSA1zDZonTFOZQWTves10a40OViplVEYXewiRi5EV31wFh9F
         cqkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808742; x=1797413542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=xRtPicETLvIyKPNpYN3FN2Lb+F5zBKMArfGkoiWGqaAUQc+L5ZH9PSHTs4gBvi6PwG
         VrYRCTY1uTE3erB+peqdql2Ux4KK2b+pQGRTXJoqxYdgS+KvhiNxLgty5HF7aWBqqJ+r
         T0Vclj6QFLUY/O45Hg6FzOOuwuT/yYOzPU5pUEx+2YjgyOdToV9tcXLM6n+/6vbijNVQ
         TzR7KxRZNwyRGVSmTUF53mnLa7SPwE2oLbqAz+ZQmSufSga6utMLlLESeYoGny4JkyTx
         ChGk0soHwBKLER386y/QLUdz0oz1eiYjFkXXVheYE3dnWnBHaA/PGoiTLd01m8gbNmRP
         tFTw==
X-Forwarded-Encrypted: i=1; AL+hErH3SDHiANi8HXVVtRj4snNodpOkAn4rFAZFtJkNDBrxHGEreJl4KZFkZsBHlR3fC85QqtWMoFhgErYWVuso37Eb@lists.infradead.org
X-Gm-Message-State: APuU4Z910PtuVqmChL1TIGEGJeWEs5kNahOOilvYOwSqRSR8VhQ36M6C
	TghyoxAlORCqZ7sXsl8LrQUAY/0AQDW5OFN28WrIJln6wZwJim02wdNL/I9eHToTCIsZKot03VC
	uvZB4QQi4e112kqvGxwlnv5EL9nzfaeE16GcAiGif3+vZ0+c+M4G9vVyaBC7nVxDKEJkPYyritM
	8Kbw==
X-Gm-Gg: AZFdTZfTpQc6g4i7HoPEqSn/WkDVypzyjKiCz+Ozcu7t98ppNYGuhJ5sHvoFKT2V9Ug
	oqWVRt9Yo4hUbwOf/AcNk1MUMCG+sJ9AmZ/5soPzstQeUcCjtjHbTkfn7ARQhf8Bzpn1LUWFHFX
	FSujzN05hM5HNju2yOQytmnbKGt3CkoWMdei+xUM3X5Morwj/cP3v/5IuxUlzDv+5T6E8oKaA04
	6HPhW4oPLvFjBQqtOgtTUxMvK5RI15mM6C7UUzCixdtT/YM/jFwYJtDU2PwbEMyNNX8inwv6YAg
	n486biU8lz7Dyay3O5wmL+nKVOXSxwvE1svrwfoJrwnHZL8vsNvE39U8XsWSqRcagw7jUu4WwQh
	kWGXW2miyCn2kzosDU98Visz08cBn8S3EsMkV2OzS69pR3q7Ec2axU86DPwZH9xpsIVsI6g==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513671cf.5.1796808741890;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513431cf.5.1796808741327;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm63387766b.3.2026.12.09.01.32.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:32:20 -0800 (PST)
Message-ID: <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:32:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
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
 <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 50OnLokhH36C27_RYhzhMWMdU0MpNjHR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX3a9k2YeT9FGo
 yrQ3u5COoo/8k9hlfbmDYoxvLg9x4gSml1qUtNdRPbMuRxqwD0E7D5CvjkhFw6fqR+p1I9jGOXQ
 BZhz7DQilz1f7+cIA7VDs8Be4aaaN0HgPDVNf9GYDJq/3QSw950tvWVypaGA7hs7gQLWmLq4bOk
 xgydJ2M+R/tNkhpv8sA/bHBGJbED70qRmuMAcvwJiKFEKGy6EcB33P7Jv6DnLU0pAknaPcrV//F
 cOh3GZ+IC1WwhkyFeuAq+RMmqxEmLDjlWfJuIOjPAe1LTe2l5L88DAP195GdiVMryjJaze5AR2A
 U75VIoyE4vKXuTjCShd71VRI3/sOX3QXa2hwL+gClcnTCXRLgx2FP+QY8jTZN6hC8NsXdZ8E4bj
 CKTQgZO4VN9arxoCE0ht61swQnRH/xvA8G9EJ7KPncWZJfMymUTqsKEQOO442wDYT7cmsXmzh3E
 g/rW9jyq8vmi7WsuPQQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b192026 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mpaa-ttXAAAA:8 a=HsnXUB6LjxI_zG1muzUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 50OnLokhH36C27_RYhzhMWMdU0MpNjHR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXzpd4R0u7zcsx
 TKhalX+SgyGkEbMjzHolievYDJiki/kNP43Jvj2ZFKJORvBHngq9zgae5SRoxXkcSq4uHTxGBIN
 +st8YCTrHIETFm0jyyi5NXi36h6wHlE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_013246_589518_1284DA10 
X-CRM114-Status: GOOD (  14.20  )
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
> Currently, nhi_select_cm() in nhi.c directly invokes icm_probe() when
> operating in non-native ACPI mode. This tightly couples the generic NHI
> core with the Intel Connection Manager (ICM), which is specific to PCIe
> controllers.
> 
> To allow the NHI core to support non-PCIe platform devices (which only
> use software CM) and to cleanly decouple ICM from the core framework,
> introduce an optional .select_cm() callback to struct tb_nhi_ops.
> 
> Move the icm_probe() call into pci.c as nhi_pci_select_cm(). Non-PCIe
> drivers can omit this hook to automatically use the standard software
> connection manager.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This tag chain doesn't make sense as-is, either take authorship and
drop my tag, or keep authorship and the sign-off. This is a
borderline mechanical change so I don't mind either way

in any case

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

