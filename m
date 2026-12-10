Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4DB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GYUqPPut;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlB743RA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=GYUqPPutP2tXKN
	ml85ZItFwmYj2gvt/rCEAg7HaxtaWkZqIi80jLGkRDbmcd9rio7Bx6tNduTo4NowbbzP5tkM1l/Vh
	GzZByufRcI4xnJ0Bu+SesM5D0pMZU3B6Mzi0H+DAlTu+gd7zy7xMbQ5sQVh7itFzN42Ucq/Nk2lBX
	eVbBKYx8JV6Z0urMthn+gI1EfQLXIbHQnylhC4QYlzyCtTCkoKg2SS4WDX+o7QE8GVeaW9jc6JZDn
	LvEPRbeVyqnxsEMv8XKHCw4FZLksSW1JLsZ+3hdWcEKrombdGF4ZQte+CQOC5zQ4tqe7wmb7biUtF
	Mnh3qM2ygNl0CNtfkvPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd8v-0000000Exy4-3RZh;
	Thu, 10 Dec 2026 12:21:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd8t-0000000Exwm-0MLm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:21:00 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8weWX008457
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=CcH8s6jeBw9I42Nq
	5tkXSpyJZf4rYizGczuvHVyxeg91kvLE4TOf4z9STrfgdMqloq1NM79ByOI4qU3r
	8JetVkxjqcEOoLmr/P2PJ5ZezdEWOwNHaKPjFtVolVwrTZU7TLnPcZYy0XbHPBnS
	QMG8iSp/H2IXGlmVJc451l8HsJCRjsfOoeGe63m609kxjRTB+QuVQhNG3ztcvzU7
	xiEyZqlhsK4OVprPebSpERVJe5HXAQaAFYdjEW/4Jz+BoJrg95GAW6LI0w0pEBEO
	0v3kqA7zRupCqWWsc2TPKOXyXcSZnezcXMTacETXZIV8t7j6l2UDyMZcklbbkRT2
	ZUtoVQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03gy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:20:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a82728c30so42108885a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905257; x=1797510057; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=LlB743RAEZQ7j9lsbWncKXRl2P411Ki56y5O+4kubjDhUQDNpsgZJ3vZQptlhOXuTJ
         o7g9yCop5Le7kUeJzG/FJbtZOATOEZXcJxIl0Us/hKvtKPonKVWPiPJoDeYdy/l7gf64
         1WfNonpf8+xuLgJrzGtYEYXmMik98oeUHNnmDYiFsAVS0CRjWfJ4YmyQgAhwUfmsZADF
         lRhvyrcekZBVO6Kj3JsNtap1ET0L9UlAmjxCXx4z2Bh7SaujejXwpTX9Tnp2mAou0Amp
         nwMdEm6Er56fR3b+T2AAOhoW84Hs9/8RTX3S9J0PeBz6zavxtz1pjuhN10KCkoiwbmDv
         gt7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905257; x=1797510057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=0aDyZ/YU2dHuSEzDK+eh13YSHMvOyG0AmTQYDcNDuHXQN3ndx0ofkAe9vsjYq9N6uI
         FZwV3wTnq7dnvrn0LeDdhsimA6diiO9lCRXPcbWmtGBh1u6P0ZYqWMBcgwb2OslnqSqV
         EG6TiMwG/PdvNFBXsOcJqRuMeVCuXjGNWa1Dx77+JOiH51YEmZ4BXHUlqlocL7/dk2uk
         fkH5hqG+Gj7/fkm5hq3IAXu0hzX9EYLl7T61BLa4cAI3pGfgqw9wtYO2P5yk453GR8XY
         9eaVlsHmqvy8FLjUj2mIdFkHXb87CK2lRAgo9ZVXEgDYUlWen1SSPO/2uLhdPQ962U/F
         iTGQ==
X-Forwarded-Encrypted: i=1; AL+hErE5IWAmQ1CL8wKHFErYHH8vz2IFcl4u9jKh7umI2aNKRmT2/cYM3x0J3lI4Hgx+kcqJzO3sv9Xajjj+FUuWafj8@lists.infradead.org
X-Gm-Message-State: APuU4Z8+eGp9KEoJI00YXC3JcXDFYsMq6AclNohpEeGUOLhjVnOQHqwR
	4mkS8oY4zaBrEIbjqK2Ih3CM27UqV+yBALz1Q4GBghspywPgrv3n26DT0j2qVyd7xtmv8uHmsR2
	XF/P69ftiT77/O/VwlHAoi+mrJg1PMpaMRdVRup5WrI2UEOlcMIKxirP8EcZS/Vnnja/QjKJC/3
	3ODw==
X-Gm-Gg: AZFdTZfZUqXFSjdX0CvPL3jYeUp37Engz7Ljp/tM4su9Ckf5dkUqq5SZdmL/NdkkFgy
	7VGALtR5iapTSfe99ToKf6xsYWZQeSGdnUGbv4fFPoVzWgmI7kb+4lq6Kh4n7fMhXEw1HowFwro
	36OEtJsxG1cwXDT9F+Fn3gJWass2FjMrat+mEnPATkH+ESOS/LXrz6F9LXPk1cAdzHNfQ4PgQrV
	OKG/FjGPQG/o5+MIxUOUcJwQpdPM7jh0EBEjRID5GjYeza84o60neM3f5bmubPl2vuvyOO+M1y1
	nW04wKelYVrd39JNRaHKVvEkX8xljI6Jwsa6Jxw20r0C2Pf8JqSl7s88sYfrvkmfLkHnfolBO95
	jrwuqiIxN2X49iOLnrky/64ZINzrKicwdoAtGNdsFT2POE3yx3MgqAhug2V9ooIbBC2DwFFg=
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950705785a.5.1796905257223;
        Thu, 10 Dec 2026 04:20:57 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950701285a.5.1796905256681;
        Thu, 10 Dec 2026 04:20:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66676123sm1695640a12.35.2026.12.10.04.20.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:20:55 -0800 (PST)
Message-ID: <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:20:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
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
 <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _-08sGuyYv6qlyxFvmxysQ9Quh7Y1C1Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX/Wtx9W33RJuU
 HS8hUJWxndL7uGLf6qTBLvoTnZKjicYyiopF4gZHeMeGX7WdJm6RUJI97SuJ8GjRMBLMnTm1J0L
 j6k8v3sqfx4Js6X5Uzi7ynlrEQmbbbgG4NcCTkSeh/lAGD4J/Djj7Ih3lAW1G8Fg8WSE2dSnCIO
 YA7X9XA4em5L8SCfYiesvY3T5mQQMODxiPDeC8cqgQUkvNbL7KI3i07p+QR+qw90zwm+Hng2ti0
 qFKY9B44HU+ChjpAb7jVfhG2OChqo0TnCI4Jzc1r0dMGOTrE+4pcS3AqR1Zxhm4y3JctwfCyzvL
 mLVJr55SQ8HmyrScu84yuJrEAQlEZxgofaIy07AdGgSbgTR80udwl2YVORNdL835Hhe2dlp8eYl
 rUIDC/c/79S0sytOwa+j/ICxO7QzYmCYJ4uboApFWsOMI42Oo2MkVP8LQJFWR4SMWV+vNn6xYBW
 LuLLNcQCdZl5hd1GHAQ==
X-Proofpoint-ORIG-GUID: _-08sGuyYv6qlyxFvmxysQ9Quh7Y1C1Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX5709O76WWWps
 lVu5vc6IOlEspHgad6cdr4YGRV/phzCUebNbtTxhoaHNWMcPClHoTUunrGg3GX9mESQyAZwAbTD
 UoFXRCFvQFJxebytunYKe40j2LLlYXk=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a992a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=I__mV1GmW9er5O8e6C8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042059_231184_7B58BE14 
X-CRM114-Status: GOOD (  11.60  )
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
> Commit dd60fb487e55 ("thunderbolt: Require nhi->ops be valid")
> previously added a mandatory sanity-check in tb_nhi_probe() because
> ops->init_interrupts() was required for all drivers.
> 
> Now that non-MSI-X interrupt handling has been internalized into
> the NHI core, simple platform NHI drivers that use native software
> Connection Manager may not need to supply any custom callbacks,
> leaving nhi->ops as NULL. So make struct tb_nhi_ops optional again.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

