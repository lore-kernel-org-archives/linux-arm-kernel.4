Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4EB606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oANli0MZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fk6NW1iO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8j2dClu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=; b=oANli0MZ8djPyj
	WWKNqbtfpI3KDx+s8MAMvSU/jwPsvRiNQxzDYtS8LIcsofpjiiERNnaJKH8+MwiQFF7dD2ucV1PI5
	LIq41C7AVfLsvyYPXVEAl3zBqR6pG+nMBx/YaKwkndUaHXHOQIqa4IZIb6Mbt8cVfIK2FT2oWbJTG
	MzZ+BSPWcbOQje1yzKW23zD8L3E7+3zoLi4IUxqtdOs62xWRwbIsAywcE9r932kcEehVhFwJM3Gd+
	CfjYWM3fqNTWUv05yJrYLw0GnGxPNidHE8lYezLKPb34NEsla0fr3oxQgqK92oVd4Z+JO7V6MX0L7
	JubV5hMF9dOPQpfD4v5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWgS-00000007Fhj-1dhP;
	Mon, 21 Dec 2026 06:15:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWgP-00000007Fgk-1YAR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 06:15:42 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4am6x095796
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 06:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=; b=Fk6NW1iOjo3Xti5p
	5NRhFyMnfhzhDvQEYkedjCSVQzK4Xbp5Kkp9/iEcTx5cTHG+EEIfJ4lXpF7VVott
	ByxS2w8gWsK5xo7XNPuOjsbpFtPeb8t/dpmkuVSaBJu2RZW4pn+WvjLq8GlWHiAG
	4rIKrMj6FGlEdrRsCT2zzFriZDVpsgVA1rXC4q+ujO9sdUSJSlvMAxFUVqaTrJ0y
	VIfUw1PZBa1uLEojlR1um/MlMlI8JQ4JQe/g678+Tkthy4IJroJjqe+St+hRI0UB
	xm2Z8BQK/iRIWxai75LQiMCm5Bc2GbkZRjxqdIR5uPLmT3y0aefNjcFAjPVorMrc
	WVMFzA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfctde-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 06:15:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2646160b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 22:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833740; x=1798438540; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=c8j2dCluYghXWD7EpDsXxy9vrXLytEB5/dDPq1r4zHcY7sIYAcG7w0Lnmi5XW/DQwV
         PEZzqr6z8MmydkQ1Bvz8J2UHrLNOZ0BWkwOvMoxUbNmEOpC6L/mnZbc0kzy1RLWAdymj
         CnRYm0E+T4bZ1Mvyrm1TlCqqnEH6/pf/EeJe/Ay56vdEqyaaPpyzMYzHnRKMNZBawyiY
         S82cul89Iq9y4FsW2I06jYb9S++64QKJb7hNSmXdSz6Qo/YIqxaOSAHH2UEXs9BhCiUs
         qhtTHSU2UqLZa0jrCuswwAnXe4ZBF5Ps8W7n10+lCyvVBF9btANsbxXle0Uxe9kLRPqA
         CWLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833740; x=1798438540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UA7GDHnRif/cIppz+PMaJBh885gIGI9kasas81hzQ70=;
        b=beAeLNiEPK9nmeAJnmFBj14gpbh+B/CBtckQklj1yoWC+959JAAmL9YSIFSQJXWIA6
         I2LQO9XvKJhBq/rhHGDX6opp1Il38sBYDw3kn/BGDk4jtQ3e6UjqOEeJbz3xdMxyDz3k
         9Wth1LnE49DO8xifEfWqLejQv6oylVeeHyvTefceS+T/3qXLyvgOfCPB8iYXupi/qAX4
         VkOpcoSvZXbd0Je2LbiPrZHOmCTb9WGyzm5siOVu7pAJb4kQ79S7l6uZpnXbERtRpmbH
         9cbCqnEI/rD7f56lZxRJWOfacKGcKID+5O6WZ7CvqQUaSEIVgs0Sq7j2vm5zVV4R6MU8
         Eb0w==
X-Forwarded-Encrypted: i=1; AL+hErE5Yl5TkD4Y7b7npbTI0TKgtww6mlS0Q+3yEC29RcKudbKa6x3uvSVpvckkrgzk0BySocmip+ixaSmw96fct7Yl@lists.infradead.org
X-Gm-Message-State: AB4q+uF5vos+I+Yb1+1I+FVuFWcXtswWBKjIDkwu3JISDlsmhp4BXQ0i
	DFwWlVVyGpz9lnzjdpJHEEkk6KS3XgdeNKDus4ZJTR8kQ8tLRVZps54yNhVt5hodNynR67Nv5oz
	jete/8bSApKemMTxhs7bvjGeZR0xUmDfMlGLpdn+saTVoAujTcPBtaHzUzmuocenPNLvSZkvB+e
	D3yA==
X-Gm-Gg: AZFdTZfD7eD3ypWr+uFimVjpU7+GL0e2mvay+CsK+fwH36RuzvscMtAqCIi3WlWybtc
	h1SIpL3YY2Aaxct3zcqHWnS1oBcnMlb1EVWOwZF9IAiT9jVVEwHe0qhtB+0atqa1W2cSvWHY0Qi
	mPUnym1i6t+1NDqx5IKYIo9TQbBRICAHrY5MuprMgq7Dyy7DTEpzJeofiT0IKT53kFcE1KWR9dj
	N68UzvZU7Mb1OR60U1FenMjlOmPPedzrjDXX5wbwcxAge3CyFoBbcmnZWqg7Y52IpztRXbsk73o
	utquP/LeF0zJq7dPjHuTXskSbVNpwzOmCmTfVIgS5QSR+D3+uKqosfxeFJxkard9BRJ8fb9zxxD
	pzwABAadKLl+MizT62nij9HXdA69E/FnWrZBpfS9vwuVBSUpKFt/qjQ206Qhnkiryh1vLsAFgum
	ygPpqTwNO1OwnQeZSHIw==
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871840b3a.53.1797833739801;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
X-Received: by 2002:a05:6a00:ae0b:b0:8f2:49f8:84df with SMTP id d2e1a72fcca58-8f249f8857emr3871826b3a.53.1797833739335;
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm4468304b3a.0.2026.12.20.22.15.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:15:39 -0800 (PST)
Message-ID: <ec6f398d-db18-4271-9a73-078bead3e9a7@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
 <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
 <20261221-072422-re-30f4aad6@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221-072422-re-30f4aad6@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1Z1zsw1gwY3SLlB2hE6ady5WxFNqlfar
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0XVPcvQOfryZ
 PbFniyUfbqWyeF7RbGHHG4xnl7j7l1cXJAgsUaLAgAEKzZnPN19msL7WMOAFN87iTNvRk4LNM2S
 /pzZv4hwTBAE7ZJzSSNiEv+oFbtMMiA=
X-Proofpoint-GUID: 1Z1zsw1gwY3SLlB2hE6ady5WxFNqlfar
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX9VkdpC9259Ea
 VjmwaugprS+MiI3eoFMezAq1t6okS3HmgUbQe03F60CHYyvw8w6ckz2OZr/7XqrAqIAIc/JuWdT
 us18dvb9WC3kvFuIzAuYZ0ssWfqVQnJUqUrK9BYkPvlAYI/M3nLmisiSdJLT7Tsy9ub0gqStC78
 qEFEyJ+abbh0+qLkkcpoE3E9pawxbzAUkTuLBYWC0sPyYFMhapIFdvHZ0J7QbN94gjPZHWzc+n6
 aRE1yQhar++WHJEmCSlV2xV8fVtvxa0KYqHE0CMfeMc4IhFOy81w50OO1v4bYennVFeg0nc/giA
 9eiX9Q6qaQPJo/vicV93vnWUj2EGJJNEnFx4NxPu7ikLkorpRtIWOwUIevG2q5UqeGXa+ggeaa6
 YjiTcmMws++oJLSpxpufjIyhEHfeYSgyMDP5W6N9RSLGcLkXgXDwCNAFXAqbWymSJxycD4L/CMZ
 XS/3U42NLh4HCaHDRcA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28c40c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qiMJ5OqIuosrAXHajjwA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_221541_444302_71993D8E 
X-CRM114-Status: GOOD (  19.33  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/2026 10:59 AM, Igor Velkov wrote:
> On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
>>> Set 255, the maximum, as pcie-dw-rockchip does.
>> I would suggest to use devicetree[1] to pass this information for the platform
>> you are using seeing the issue instead of hard cording in the driver.
> A devicetree property suits a value that differs between boards. This
> one does not need to: the only cost of 255 is a longer L0s exit, the
> patch reports it, and the ASPM core keeps L0s off where it is too long.
> Do you know of a board that needs a different N_FTS?
I don't work on rockchip boards, my point is we should not hardcode the value
in the driver in this case, if you think device tree is a overkill, use driver
data to set this value, in a new controller in future, or a older controller
if you want to set a different value it should be doable.

- Krishna Chaitanya.


