Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DBC606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TmbBb3cx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi/Omf/P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJ83GPkZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=; b=TmbBb3cx1MaheM
	03dsq89AWKWR3nnWVHbKZAN73eJ4+2JY4mYJwRkE0c+lQoKZZG0kQc8XVsyHEtEhyLl0YAH9Tz8B8
	0shXR+mwaszQPUXCA3cYARpHQZj05HxiWx2Wberz6nFgKN7KyIOry5GfKRaBW4OYJ416K7F1BdgGS
	FxIhoZa0jS2i4qpZQ1/RFqdmYtefkHKNncTganZi/Hb8bJqZphRrfE/tQvuwW7blsr9oli+k8Tukc
	KWyJ1/fCGq8i9msNtzv8e8RObSG/30Q3AInjmXlu15qiUvZN92h4vOeRHm1RetGgOAmwoehNTOnUf
	6G2lYlcXX5lu//xwZWeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasu1-00000008pDU-0cci;
	Tue, 08 Dec 2026 10:58:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xastz-00000008pCY-09ev
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:58:32 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86BnM3956310
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 10:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=; b=Gi/Omf/P/sW++81D
	+L6zv+4RCrnknassgENJMK3S6DbSGV3tbBfPsXr470mpnwiz8nRMNK9R0feXumVQ
	+djWCB47JGjNORshwBG6GN6KnsZyhl2XdkU7f7JYmL1pqilLJ0+ltS+QsrdKxrrv
	s5s2mmWfNpeMG6JdiNB95HRP2D/kLSp6cHYI3P+sp5yGbOFZJoTY1pUKkcwtxmeL
	y4MuKSAu2s8+dpfwSgma8IICo0VEodPnWY34slHBrOgS+PY5p+/780PQh7IC/mFl
	zjuRwAK61FDFQNv6ykoEsgAN3pcOzbvE8shQBSILrHBYtk685Nc5fAFh+JwnyIds
	Y7Ucsw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctrws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso3966452a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727509; x=1797332309; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=bJ83GPkZw8HakhsPGncDBzfqK+vR6VkAdLSnaioaj5NvTyiMXWIxLtkyzvBID1KZiX
         cUwEddBe6oPcGW1dBbSqn8JfDPwAQ9QN5IEFW9qoWgZi35W31uopJ8JTQRX4vmnGGozf
         XdRDRaZ9IF2xEDeLLOWdmDAEZXElLnLn9wtExMjD5hBtYCn3anJdSqOjKfWN8jOoNPNt
         o0vlZEjx3R2+RfaK6qp0KSo6wGMi4vmE5VriJbtjxgAFI8V/zroCs7kJeuebD+mUcqY7
         lQSd1TincSuRVRrd4mSIFvWYw3MbgCj1mm/MkkKMocta0wWg20+Ggc9bkybN8TLh8nGz
         xzEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727509; x=1797332309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=ygqCuFIIv8dNzvcnbqZx6PthcfVst/BWLXKPeeiRoU6KKu4v+Y8J4ExPqo5LOxBFnB
         hgGwuYpyAkYZ9oj/BbcPVpO4W1Gh9Z4o98R0m9P+Q6Hav38CTf6uH9rYX/LZUKlhhwZG
         yQEhq3MAC0VqxwoDqy3qkzDX30IETwfpue2QWkMX73K3SxUJcfAXu6NlWgsx8HkMc+EZ
         ewrDmZ86fNgr5HQ2bHQelRqhbLZBpWqM2cdKFpVkLCTYr2BdphgkcaFHsOTcmp10OkpR
         Jkk83g2kk3rTVwcV2ns3Bnbe//zCkW0SpHCtKjxIUJlpEeAcFO41M1FW91K6/zaCbpOM
         dVCg==
X-Forwarded-Encrypted: i=1; AL+hErGPMDNiWNatIcoQ8LQ7Y6K68OYmpwego4rajPaZ2NyA7L8oo9m/t6dVYt4cFXng4CGGt54B0IZLR/BDvxyfKoBo@lists.infradead.org
X-Gm-Message-State: AB4q+uHNs3hV52yAOzOSrz9K94Q/oYr+slI3YaG1JbwmD86JMw0UcBDl
	H6PeyTUVuPqIaR0bk795UmdzMhyRMlOi1r8kwd/l86JPzZgkFwrdaK9lBFW04u7Fa7wZRX6C5Iv
	iB3sqFoPazgRi6CG0yikuWggt57/aYAeXW7ovR9O0jxtiG+k0/HU/uCS31nmiXBDvIT60ltY+1H
	NApw==
X-Gm-Gg: AZFdTZei4wY5qrvsEa++DtgcMqe7IRwQOeWxPBR5Nh0tvbTfG8T4YZZW7yeFZrMvXA6
	pYL5HMIxB5czHEnCSXHyI97ae0TK1XbaPOpjWAqM5UQYuUdWnI8/o6sGi/nX58N9H5BHjV0ul8z
	TzZwbsr/Zv3T87lhA7Yb85g6EK1GKmgDXDXGrmwqOoK/qhhbj37gMLXfrc3PfzyMhlhXcFu6auy
	xl8M3aY6QyuSiMLMwpIIvQUfq6PYuyq+hZheTBTnLXWBjOTn3VxXoO1w2Pv1KZgh3auX1PFGAz1
	TZT1s6s0nGvoSRPKc5Mz1NC0ZGW8pQV8baRr6OHdxNmCw5yXwtvdiNENrR5DNMRUSl5TybbDSyR
	ixyOARwMeQ00yC0XjbrRdSdKNJacujAc0splpkbolwYT+xk31LZuk2eqtkSdaTJKTskZze2Dz1S
	O3jFWo6VfuxpHs3m8LQTW7CjTZU12BX1MLPyRwcpXdd7aRS8FfWeyIvaL0wfuOiL0w3QMQ
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689141a91.7.1796727508739;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689132a91.7.1796727508258;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
Received: from [10.79.116.171] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm3831768a91.2.2026.12.08.02.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:28:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e2d5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: J8QHLBWiXfk9vmTEILHfrLsbTlIXAhRh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX4G1cRg4tkJq8
 3iaCcj84zyLve0n2E+LOxUpHf0TJJe5cZIxM0f3YSwmnw6vqLKxHtJCV2Mv1RXRoE/jMfvD59wh
 xr9BHJY6hSmgabI8Uls1YI5WwQePij3KT1NursQlfxUXGneuu7206sNPWGSVeqATR3AW0BX6t01
 VRsUqAKQ1VbrBIW5bD9aljMikm/oy7miFR80ZPMXWmDUo00Q6K7zagKbhk+Ya2/J5KYjFK8mjkP
 +FhpEnplnu/4dQPwBGf8Tk1GN+kwLJ6iVcNTRgHO18sNnyxEGXu6spxfebISUKu61sQSb8zGUjo
 B4u3lN2RURytBCtMKB+ET+K7LecxN1ReKQH11Zmh2YDN4q+S2JnC3keCgByqCFasikTFQMJoZn8
 iM1hNui6wR6cmsaozg4yLSna/9oJc5sKriUDUdjFXf8+/bL6KIBHDgtqh+ZWAsg+uUdzxQmvytT
 Bvrl2pgsXMVtnRAVxhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX6aJgUYMPjkVY
 vocZKQcMBCOEXwVj4mQH2FDONjcTE95vQ1kKowC92QJw1WNQXDw9xosFyV/vaGNIpGetjjrK7c3
 L8JhRlIGjn9CRcCIHu9gA23IgYjgBAQ=
X-Proofpoint-GUID: J8QHLBWiXfk9vmTEILHfrLsbTlIXAhRh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025831_208888_FE425064 
X-CRM114-Status: GOOD (  14.81  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

On 04-12-2026 17:27, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

[snip]

We tested the v6 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.


[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v6/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag:cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek

