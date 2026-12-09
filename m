Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A14606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=icxLwCOZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Qt4h1903;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9bOdkTy;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WXImok7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=icxLwCOZNjuhvJ
	f7qm0mFuYtz0sR8cv20078y5MlAQPUoId9IozV2A8iJ6ScCajpwF4PtGqeCUatnjPRhdq8t5Evko5
	kLCJAn3oTTmZBq/+Ti7I55/Gp/Ibq9hOEDX4yNyLfOzcVJNxHsKSgRwWtsNn1QQ/nJoDcoXS7ADcL
	zZ5xYylFCVUA2z45TBtDEuG4UCPspvW2sBfw3vTxqScfG/EAQIjLOv7yrZi+8shJsdV+lqs6z5kyx
	YGiTdq4z6aUu4wTHTeDu+MO/B4fP9ZZqvHXud9rEKYWbykhrnVzD93iQ5oU0cygN0iu8u718+KsEJ
	JR5uJb0oo9IYRPxCWW1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyx-0000000BNpf-45PS;
	Wed, 09 Dec 2026 09:29:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyR-0000000BNj4-2GSC
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:28:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=Qt4h1903wFtD7TWwwFOhrtK9h4
	CnTUUlo/+mgvHQWdV1R17Fzhb0olg0YkxXc0ivgOH4uBEaRACGxmKbvZJb475CEqde5l+mDIiS2gg
	hUfr4NkLid971FoeoQUhUNc/jZd49JjdGXNNFMJLgIWuSK/Rj7cHScHapFptvzMyEAvyuGvl1Eaxb
	TFyO5YAfDezMD9jmy15i49CYVm3EQ31W/F5kKb0jcxoRXStHpAf+HKYvBV8L1iPrAORPKSIzVRaSX
	KZgdoOnVZGx7aABii+ilxhE/sr6PBU9WRQup7Jwf4cpVAurHaA34dF5mvOZ1I8NmDScxz0rlXSAS6
	2S/FRwtA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyM-00000000YHJ-0KKY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:28:30 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aCU1502687
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 09:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=; b=j9bOdkTysXcD8jyb
	+x7K0z9TvXnCePLXZdD1XoWoUCnrGDyYcRJCARRDjLPbxYLs4mDIaSOJsqtBxko0
	YYpYtWKfNfxklkuAz5B0/FnE7+ODyzqONxstrDOST7+txCduMVWmYp/0tqQl8yW1
	YfWJlKTpoaXvvc1C+nr0uZ4Y22aettX1NHyXBPx0/NKbJl63lRx+v9X8Bobd/AGC
	cdkijH+0APNwYuj1tGO74mh1hkLkMVEwMN0Kifqfb4XA6Jsmk6tuNK8VQTPmOXVt
	YGMBVvzk0oqXeweHsbE7yOrXg25CI4kBDnCEGc8hmeDRtRq5t79irr54fLeTn0+K
	bjHSTQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmsghv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:28:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1419891cf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808500; x=1797413300; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=WXImok7rlCOGtOSPfpQhWzHe3Mc/fwoLq653SctBNrqT+i7paxRPfpZePNac9Q6gb4
         w2Gv2jwTV5rwRx10Tf2VMsR2Dca8JM6WXuD0MXkF37Wp2tTYPDIN/ek2k3NKHovhVabR
         ccZRD6PxYkQ0R6XqT5mYOz1EjU+5VEn+e5UlAeMttxCEeZInqfqcJNjlthvc/LB5Dg9D
         ei7nCh6AqNmZqZAHcF0q9Ew0zmT7xyrRMGBmHMni8HhTv8obfy+2yUDqW+o9/i16iRRj
         9IAbjEKCP6nE9FgID+4eSJJafSa/xN0e5HqlsbGRBZtp4nVgLx6eRLasS8ayYLeQNWLP
         1Ypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808500; x=1797413300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzsKeBJNq4IjIrHJTRINth7wkicfwi8eaK0PoMRSz90=;
        b=X1igphObrF/WKe+1YZiDAaGPxtvNgXkzIUjWmwcCib3OSzPjF79fRutcwcKrKIQ94/
         /fp0y5S0tP4mXiFOGDDL7Ps/vmHjFGQbdQ34hHVvgz/GWyr/aACDZ3JsWofiCCuHmVnG
         aAN9g1TPw9JpTDQORk/WIBtIVjlv4TYid/O+DnEhz4JIHBfkRGuXrIui2gEcVF427ven
         wfP845Cpa/6iNRW2FGzJuxaCeRFmol4G3BXiksrchSOIYocCVgRa4rUOUNwx/FY5Ot1B
         sPbq4kjWtbRv3yU8uhXoF8CAS7/+mZNXKHkA3iH9Jer0nD4QX0YDxkKLrMFpf3pBUCEZ
         eNgQ==
X-Forwarded-Encrypted: i=1; AL+hErEWETZW/kyKMQcdiforqrIZjW0d18hezFK81VcmQkrBAv4c4VPhxIfOxcj6lcF3T0l1ZG2lSObnFFZgh3aX02uT@lists.infradead.org
X-Gm-Message-State: APuU4Z++6boERnzD2eAsoxgcQv9w+Hi1oLaCyL9NCO0zumI34wLF6wQT
	q8hVEyusMUwHZsHexTCBFFsmtUjzHfNw+QVP0laP+HlGMsAcO5PHMBqmbyL3oGTm4YQBSF9Yuau
	LmMaE96UGIQMbd6Pj+T3Gr9rOHxePffLtunRGeeSTQx3a60FbbmIkY8U+UV4sWFNtcdUEeatDU7
	ebmcgEgtPVSA==
X-Gm-Gg: AZFdTZcSDvA9em4oI6MwCnUFwUB9wH6WqQcA4AtBXqhd3J1wTJfJ+Q2jl+BOzxPP9ha
	RjkoMKxgevL6crL0HP10gEGHpWCvY+dNBUuwffmgHWvnGHAB4PcXozUroX5yBTqtCqzAx0zUCHP
	AAnTN0hDflfYBhmgpKqa3M+cMkAmMPuyazlNMhGmDOUSGUfkkG7rTCdHQGfG4y1iLAsbqB4xP6K
	ynpGW3lz5sRp50E7GTVeeYzxQGhtw+CgCcBS7kJH8z1hL9mVAF+AMCdFjWLEd8EjXqfXXReu6px
	Q+++4BTwhniroOs03eauFkYtf18jqiJK8f5hY05mqeIoMX9ZALDbw9znRWOGKXqpjsHvsYcnDOa
	NoL8Fvxg4gUlWYMZkznPuJWthE33mym+cRFK3U5YqSryRHH7d7ljN/cGugv7gzypU0ixzxA==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7875161cf.3.1796808499789;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7874971cf.3.1796808499180;
        Wed, 09 Dec 2026 01:28:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm59131866b.83.2026.12.09.01.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:28:18 -0800 (PST)
Message-ID: <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:28:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to icm.c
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
 <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b191f35 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=zt-FeQYFpbEuUI51LcEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 5No958XEJRWK1F_at9ZeFzNeWGGbcmft
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX3zLyNCQSRBmf
 40Bn0kmjSNsn3iFN3tM6OCJRZvqs9oOSBbWiaoTFze7UYkYGrgd3s2u9ZyTJW2wUYAD6IZ8wwwO
 KCdtu0c3pBCMWWuEU/qi/+Jxapk3vvA=
X-Proofpoint-GUID: 5No958XEJRWK1F_at9ZeFzNeWGGbcmft
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX4cwxDtHI7GEn
 XM4Dd+4Ks1Y/R+JAt9lYUNRCmm7njPanPVKugJLVp1hlGI58XqoPPE+QEkUfvWxHImznVal2L8C
 iOybbaG/LgdjSalG6AxxTke4VG8tCTWzAfHdDmRY7a6Yn9SFJzz/RTinuHZ5siIzAerQAAbqget
 2HsRVHZQ6eSxhvdZzBmWu0pmG58hyCXMzhEnCaJvLMbDHVe+ghwX6VQGcRzLoHXh2vKcG4Xu5G7
 NTcnefWsFEBIGNp+7IIRsc4nzHpZq+zxJUGo+jxM8fvDmsCdzdDS9G10q2KFGE/AwlxuQoQwKh3
 wUnr7qPiwyua7rNNIlIFckKbuM71xmc8SPYxGFBtkDVlZZOFEq9YKclM/o6vJJGBdbt6xHBZ8ZB
 EWhTVwDE6SeqaVS8Y7nOxiJz7L8ljI9cwGXFabOOFiU9JrsN25wdrFpvXI3bQ9XrezMKY3R3lUJ
 9B0zRySS3icL/XFeDvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_092828_857301_2E44406F 
X-CRM114-Status: GOOD (  16.10  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> In preparation for modularizing PCIe NHI and ICM support as a separate
> driver, clean up internal helper functions so that they do not need to
> be exported:

[...]

> +/**
> + * nhi_mailbox_cmd() - Send a command through NHI mailbox
> + * @nhi: Pointer to the NHI structure
> + * @cmd: Command to send
> + * @data: Data to be send with the command

Might as well fix the typo: send->sent while at it


> + *
> + * Sends mailbox command to the firmware running on NHI.
> + *
> + * Return: %0 on success, negative errno otherwise.
> + */
> +static int nhi_mailbox_cmd(struct tb_nhi *nhi, enum nhi_mailbox_cmd cmd, u32 data)

These functions are static to icm.c, but perhaps it would still be
good to swap out the prefix for icm_

otherwise lgtm

Konrad

