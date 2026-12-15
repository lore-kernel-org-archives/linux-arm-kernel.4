Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DDD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0Z0priL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDND1Nod
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=G0Z0priLaL4bX4
	iDRZ8gWyZN0tTUX/Vd3IwDEyZUHllabQ4E/KXBKpG5yR14AWxWXBUnSeCHSHmC+Wv8pAQ5X+XCln9
	c3xvcvTiLmp9fmt0TT1MziWzUf7xoe6RB7k1hJXTyRwxJnFlU9ONYxwEn9OE361G83kKdvCkpv7l4
	woHIagW0qPwO7J4l2vMKMR/kKWNgUS2L3J7zb+t3Eg3I1807kSL62O4OzDLALR7VHFW6gDT2PqHUS
	fl7RBTh2s1GJGB2n1ZdFyR76+D7aC6OiNFDOqCqdN5Aex8Y6ouGZhS8gp8DAuO5vGxfHlfXIBRb6P
	b1q0l0vjHx867zjBomqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMZt-00000009lTl-16QH;
	Tue, 15 Dec 2026 07:04:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMZq-00000009lTD-42O7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:04:00 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GIMh2763110
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=GTFzyq0V9/Q7sG7D
	cfKnifBexY8Nti5Jt4kj33j/CLhyND4vfe8CDfUyZrOGe00hRInRuxZ0ZdDnppNU
	NPbBAams46v1AR7G39IL0zQMHYnS6mPG64mCqRSByPY9bWeh+eLZcqYrlFCn1QY9
	p3b2W6PotdlVBD5RBwyuLE16xMVwweZsSRQ/FlipYteCUkMEBBTHGXO5/dAhk8er
	7eEEIfmH31/nMFYrvf1qd+Gr67TGGAgWAtNKlgfHFQbYR8hRQBN6rr7ieKmoq8Hr
	hmoJlTiYEJ6J+0JSXqwXsaH5qOGjiMOXE3qEmVOev6KL2LFw9FsTOAOOBerCuWQw
	bHKjwQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9uhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:03:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso714786b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318237; x=1797923037; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=IDND1NodxzyocayfBOLMRh9us4XLrMhyTdTTQ8SLL9sTaaas4r+X06XqEzudrUiKrJ
         cBZ0gGCNBtIJMc9LCxG0GXSfFvjjbPVoem0BIfq/GMgTm//4nNn1hZkt6F7hIufQh7nR
         NOteKptrIZj2pks9kEsppZqd8QUUD1IUpCgTfk2JNvBFwbCDPNI4LF0wi2jFlAbHoSII
         po3TzbIVtDJRc4UmR2ICOfAQzD7UYIDai64HTth1bXutHKSAS8fP1djPBc7NcrDdrM0O
         AvpYZuivMoNCvYgFSRhcXxa1w6cgmm9IRdX5PCv18D5UuzoI+THdp4po4YSiuH7Lec1b
         Qn7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318237; x=1797923037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=kLr8zEK5QvHLMgoO3hVl1njkENde0ieRMVeYuHKj8hPBo8OKI8G+r5gpktqZsTzYav
         a/qVle1uhynd82Bj/Xyak4YtMrue11qirSUICjIYnt2vf0Cb7sVV3G8jPIX4XFAcNLHt
         y7QcAF6I2YdgfyzEnU1ocY17lp4A9wiLPaHOlJlzbt0EelbuRYb/ha70dXCsiiQ4mkIQ
         TZooLU0tWy46bynzERL6CQZ+vumFDcJJJr5B7e5he4V0VJ2EVdDMfQHFtTBVdCQPozl4
         aqbiRv6lAAPncHooK8Rku042e+xcghJDj9Oh59fQy5hh5x/aMCCTJf7Qf4e+XTj65JeH
         uFWA==
X-Forwarded-Encrypted: i=1; AL+hErHVK4wtziFIkBuKd6+5A8i3MqU1A0xSBi1GuLoddqFXk7LvNWt2Jki4t1BjBVPSQd2FU3LPkSuD1CBxLNTYdyS/@lists.infradead.org
X-Gm-Message-State: AB4q+uHzs2UTVqpHheAvKQjh0XxcX+GrFOAQTLYdqW0XlrUmFLthCbi0
	LUVOwHlApbcwtcP9sLWHy6D6Q7qbq8nauBCld5NkBRw9lxJjpQM3hHRepQXXD9OIV+01qpoTP2Q
	ejVFFAunWxtEe/RHt0srVqQsOrJOPX3FLfR6RGwqZNgeLOKp1Igj3W2jGL7D2h156Md0Kp2isue
	/lmg==
X-Gm-Gg: AZFdTZc+qj/fb/i0Fai4PgLi/pbnV10/RKUV4gfswgS8+kRSXRpMjkSgz61+cqoYOAV
	DQziLoz1HhholR0TlXc+rAe3dnYcui5jwrv5YJ6+qUxxOSpOzIN0xFTPnwtvTN3Jib2w/PX2FAY
	KVn1AxjV7r1Y1qCbvFNP8gQd5M5rKVblKvWT9boHDYJM9DgBW/H0TaACkwGLZw7FcRfMlM7JFVE
	MVg/GjYM4AkvycjKASx5mSI712w2P5biSv7vZoMQQtlZ++ukev5x3NWEEObrzIlwvREWvI2/wad
	QAEeYm9H3SDwto+taDaTISj3jS0gu16PB1gZOC/FPZIt/xEhUmRFD1VgIa9ml1v81T6YdHiyNCO
	HQi3knzixuvWLUw5KGL2dLIXawf4VjFH5o6AH2V7xfZ3zCrc08bIU2k6RgXRGiJpISgLDj+LxMU
	1eDnqxoMAFDqG1mOyaUc25OluIWA922SojtMSk6NucKZRXyw==
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815790a91.2.1797318236466;
        Mon, 14 Dec 2026 23:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815764a91.2.1797318235962;
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1924194a91.17.2026.12.14.23.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Message-ID: <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:03:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX/jNksYsYo8q0
 utSHjQmOmqRVZS2KMXwPTLS6LxkBe57NpJBut4LENxavb62L+j3YkyQnwK1Q9aAf0ecW0QDbwHn
 PzM7aJHcYcaTpi3SHNwFszf7fz+EVVU=
X-Proofpoint-GUID: qEMCByPPt8GrfAatT1P2178OqqoAr3Cd
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20e65d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KhlFIAADrHikXfkOj7sA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: qEMCByPPt8GrfAatT1P2178OqqoAr3Cd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX5HUSIMrwuJ6z
 rzERKV0RyLVxX/Zs5KnJWdQ+WQUQtAlYzDGQW2rK6/eo/YMK1MblvNqkV7wDVG8PuypYrsdhZpB
 lcnFRE9WIVeRds4U4sHrHA98FdAMFGtQOA9CA/37DjT3V6MMS6cuNKmKT1ngBl7HP6AEbO8XBKP
 O+r5VmxSlIM1yeyMfUqHxwowtiF6G1jwj2InsVRO8JNm6AokMQNV5xc3I7Zn/tZvL+H7SDCPVdY
 IvxhhfS8Weqkmshjbb+PWi92e09ldomZfbBAC3GZxQOwQ+VqgB7dIW6K/hnT0269F4jAaXlQHfv
 P3M6TtMt0br+VUeub6K4CBV/YkNfx9/wqJ5yNHz6AyF5PCTtD6vVJfyNky4Znb6sqrMQGgjeBpm
 1Q+nPS/MOjQA1eiO/4u0VzlyPPBdVycS3mPBtLrMu2zPgAdnOYHYbJd2E7OSSzL5fA2TxwT78gF
 p33RxJfrCyWqQ7TkyHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_230359_131404_A2029528 
X-CRM114-Status: GOOD (  15.93  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 12:52 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
>> +  msc@0:
>> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +  - cache-level
>> +  - cache-unified
>> +  - msc@0
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    cache@19870000 {
>> +        compatible = "qcom,nord-l2-cache", "cache";
>> +        reg = <0x19870000 0x2000>;
>> +        ranges = <0x0 0x19870000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        cache-level = <2>;
>> +        cache-unified;
>> +        cache-size = <0xc00000>;
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
> 
> So the same address space as parent meaning it is not a separate device.
> 
> No need for child node at all.
> 

Hi Krzysztof,

On Nord, the MSC is a hardware sub-block of the L2 cache, and that
window contains only MSC registers.

I propose keeping the MSC child to reflect that hardware relationship
and dropping reg from the cache node. The parent would use ranges only
for address translation, and the child would be the only node with a
reg property for that window.

Thanks,
Yin


> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin


