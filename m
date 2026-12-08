Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G3mxwXgG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xz8VzBK+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7scvctT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=; b=G3mxwXgGBbbzdk
	tHmywFyca7CdjZI0aaWgbKuM1YeuLZLBYAxYK3dUcZqaWwgCeRjIjDPpLEEo/94/6Qde0SFy1oIy+
	U0RuDPf2RWMKu9JeOqkN3m5HOGLTFYu/z9s8f75/XBOUSxQlrzGA1JRisPBDLdbow2T21Oiog6foh
	zz+r7fL7PGJfNljgVyBzmk0rtM3iw2UuVRL11f1bdvlTajXhxJcGinN1iBYUDGETyUgRMPp8BKlgk
	X0EowbJZm35coUX8FtW3GNWHK65gapRvDwRW/KmFyMYU608sGw6jMZ5wiemOi7uxNTM2XfutqXd80
	0inb4Zm9TbltiL7M6T3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoIe-00000008G9k-1LKc;
	Tue, 08 Dec 2026 06:03:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoIZ-00000008G9O-2UYd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 06:03:39 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSkG1300041
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 06:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=; b=Xz8VzBK+3TZ00NEE
	Xr5KjdUmDbXaYsC0Cpfr50aR9zZ4MJ4S46i6pJP0atF7Yjtpf8h8qlORcg9OoMuD
	bwpi1p3+LquZccF6u4DV2EHy8kdNFco+/7o0fINfY+L9TyK0fVpV9ex806AcF8ru
	FJZglci+h96mEMPzrrBZIPAiPGlz86lgR9brKa0GF/fP/E91124KFHdSHXuSAR3i
	+8ycduImpx/OtBI+O4MBnyoJ58OSmrm+HVBqJwKlxyA0BhmwUKqYH4LbVsUmbqkD
	shihq+ER5LUFn26sgXifWVOgTxo/np510UFWfSh9VWjpbVMuvzBagDMNLFnL+ZAZ
	b1a5Rg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewcbbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:03:34 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so222995a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 22:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796709814; x=1797314614; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=;
        b=O7scvctTqSQz9TFqROVuP6NJaNVCgGtJTsQa3TMUL7JN5ag1jUJ2ZLm9zunPN5Qs6W
         2EXM3WlC6Aj/7Iv5/w4wMw3bc2LZ7cLVS1Z21hL8AX0tofnS7DetosIeL8kkUrfFSxqZ
         uhIV0hLxRmdWNhCedt+XdM8ncqoDt58f1mGTYXixGrY7I0kYFHgVXzVpTYNKdHoBNh52
         AQy7h6CTL7k6iSAp6RjiepSrQLYrRCJ2vwlPziAqntB0ySBajf3b6dul42GmIFYaiAR3
         wWRgZcu60PaiS2ytEPFllbSqNebT99piykqPgNTX/Lhliiwf/RX+Nxj8rbFmY4xxMf/4
         G5zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709814; x=1797314614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=;
        b=ReXORe1OIBzwy9PXXpKRTfXteU752MPq5RY7mGh2NTSHEfZ00vPUw0QSZdycPd52Yk
         lD9Xlh/au1tDKRCWJUrU0+QyeT86PpAidMGpMcsA/oKlfGC3XMo7RChheoeSBMLSqDts
         walVOu5SuGyLFC47ELH4Gy77dLC/VmtjHlwkwPFG4Di8JZvJ9Zk/kyk4mY2y79f+Pj01
         i0Uwk14x+tyRFyIdUAh7SBtq8CMaXRLThqreEjpEcGN3FBeWPybHGDs/K0IoyXvkPMVF
         smImoDl6vJlHuXTfs5lU1erYD1EwFIK0YiYX8h6MssAr5QmVPP9cpsC3G1QgRJCH0O6t
         NXHQ==
X-Forwarded-Encrypted: i=1; AL+hErHUDmsF+D4rOgBwUy2iNc3l/nd2I2qXeP64BvkYR+cn7pCo0PdtgYUrC3N/jCOZ5at/cqb0t3EC6s8kk0Ys3+47@lists.infradead.org
X-Gm-Message-State: APuU4Z/nUbWNMJ1ku1cuiJqmkz4o/NGfGevFpj3Mnfr8qmSi4W2LeMIO
	+u0LJggGyCRWqCfGNWHYkVSH37sS2PYtt/cofVMF+v6uqTLaVAU29V5pkRIg6FWD7AjdwcfQO54
	LVDuL9amrNfVO8uHY+IkynDm2erA48AA2+Nvu0FmKwY3JYRbCHAomccC++2eqrt14/AiJNY5A36
	BhWg==
X-Gm-Gg: AZFdTZeKFjgjbnMLx8+3uyeRheAGJFjSLpT6R1qO1TqHUMeYQNB6jdXAHqwQnc+qTyX
	4nmMw5FSMua6MXGMOhhgaKI1/MgqKIT79iS2oJG4Y0K0lcKSftdcg7rjD2mMy+uye2nyvIu25kr
	ZS/MASNepM2OaGg6nUFGT219TiJj+SM03YsTBqueg9p1MqMiPYoSJ+yw1eEensvfmIpjiAnWqlU
	AnhU4HfQlFY/ox5NnpUIWboXoZiV1ogGf54EynfhIUaJQgecTSrLx56sII/xls+VC/QsJPIQmRb
	EelbXZBMnpT44TalwQHN4vjswEs+ZO40TW6a4rKJaLR1j89/0EQX/ZsnBvwuqfSfQxLnhGcH3wD
	fUCr9gF5tQrBC22sipzAjsNrFRZiF2EJlaFkqhR+m0ppMkBmaP07Ge46aIvxefky3NegAncsl82
	VEdWSuc2fksCdlI+OwD2diFqcswBwl/bTE9g==
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr12376516637.25.1796709813835;
        Mon, 07 Dec 2026 22:03:33 -0800 (PST)
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr12376470637.25.1796709813345;
        Mon, 07 Dec 2026 22:03:33 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm6432647a12.5.2026.12.07.22.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 22:03:32 -0800 (PST)
Message-ID: <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:03:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/7] arm-mpam: Add basic device tree support for
 resctrl
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX/Hcn7SQQpBiv
 K4bbN/17O46nv2tw58cGLjnc37krQY4PF9/movRJhT0oV7xrZcIcpR+tunhKQG2jXhtUf8pe/HG
 NOMhZw01iVcgAmroSXCum3ow4hjg6E58dnrJnULy4ZftTrx3ZMjUSzE3lin414H/V8Hs8w6ZZSp
 8TS9QFjXuafLOEz2U8DjWJJuHlePowd9Z7JrQGZ+9JbzyLIhPICpiPkmRJSZOfayNCAcrCQXcsZ
 Sje5Ms8Cy4PD/MLgD/JnBnv+yKL+Ff823iYQ4FwQFz8JBnlp1Ev+rewhGZpSwK5A143PVKVCYlZ
 XXlOweMAIbbPrzfHmATInLK0vyXlzMgFDp8s3F5V9RtEPlxy4ngpeCBd0wfmXliYkAC8qdyM+KW
 Klf+Rr4JDCPyxZcW40ToCz4DyfHhhg5t0VXh/bMz6nOtdnsSqSkxXptuvJp6vbwiCppXTG6ZWtS
 7ihTKNjx7Khhk7zZ2EQ==
X-Proofpoint-ORIG-GUID: xeHiPihVC2PUgpmSlTDga5m6Xm_dUkAN
X-Proofpoint-GUID: xeHiPihVC2PUgpmSlTDga5m6Xm_dUkAN
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b179db6 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=481S4MkAFhPkSz4oLCcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXytwvScAmNzff
 uemkSXgcZnG3KBDaFt29ytzjWygpfFzqACUKk0t7SbdF8ITA1NBtfmG3/56yktZLflQLUuUP5w+
 pGVJdXd4PE7KtEMpQjedS5dFrBQ0/Vg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_220335_666589_4292159B 
X-CRM114-Status: GOOD (  30.30  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Rob, Ben,

Gentle reminder for this change.
Please let us know if you have any concerns or need additional information.


On 11/9/2026 6:05 PM, Yin Li wrote:
> Arm Memory System Resource Partitioning and Monitoring (MPAM) with
> resctrl requires device tree (DT) support before it can be enabled on
> DT-based platforms. This series provides the foundational DT binding and
> parsing support for MPAM.
> 
> The verification platform has been updated from Kaanapali to Nord.
> 
> The patches are based on earlier work by James Morse, Shanker Donthineni
> and Rob Herring, with fixes and additions on top.
> 
> Standalone fixes to existing mainline code (placed first, independent
> of the DT work):
> - arm_mpam: fix the RIS index range check
> - arm_mpam: fix the MSC MMIO window size (off-by-one)
> 
> Inherited (authorship preserved, with fixes noted in each patch):
> - dt-bindings: MPAM MSC binding [1]
> - cacheinfo: expose cache-id generation from a device_node [2]
> - arm_mpam: device tree support for MSC probing [3]
> - arm_mpam: memory controller MSC support on DT platforms [4]
> 
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
> [4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace
> 
> The verification platform has been updated from Kaanapali to Nord. The
> Nord DTS patch adds MSC nodes for the L2 caches as a local verification
> example. The MSC register size is 0x2000, as the Nord platform implements
> MPAM registers up to offset 0x1FFF (permitted when MPAMCFG_MBW_PBM is
> not implemented).
> 
> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
> ---
> Changes in v5:
>    - Restore memory controller MSC support: a concrete platform user
>      (DDR egress MSC) has been confirmed and verified on hardware.
>    - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
>      and add a top-level memory controller MSC example.
>    - Switch platform DTS from Kaanapali to Nord.
>    - Rebase onto next-20261014.
>    - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com
> 
> Changes in v4:
>    - Reduce binding to minimal set covering only properties in current
>      use: remove RIS child node support, memory controller support,
>      arm,mpam-device, cpus and interrupt-names.
>    - Drop memory controller MSC patch (no concrete platform user).
>    - Drop RIS accessibility patch (no concrete platform user).
>    - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
>      format; use 0x2000 register size reflecting platform implementation.
>    - Rebase onto next-20261014.
>    - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com
> 
> Changes since RFC v2:
>    - Fold the binding schema/example fixes into the binding patch.
>    - Fold the foundling MSC fix into the DT support patch; remove the
>      unnecessary parent cache availability check from
>      mpam_dt_create_foundling_msc() to keep it consistent with
>      mpam_dt_count_msc().
>    - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
>      prototype in cacheinfo.h.
>    - Remove the [Yin Li:] annotation from the cacheinfo patch.
>    - Rebase onto next-20260918.
> 
> Changes since RFC v1:
>    - Fold fixes to inherited patches into their respective patches with
>      [Yin Li: ...] annotations, as requested by Ben and Andre.
>    - Move the RIS index range-check and MSC MMIO window size fixes to the
>      front as standalone fixes with Fixes: tags.
>    - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
>      include the access width and are kept as-is.
>    - ris_idx: validate range after of_property_read_reg() and keep u8
>      downstream, instead of widening the call chain to u64.
>    - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
>      replace unsigned long with u32.
>    - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
>      variables from unsigned long to u32.
>    - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
>      Przywara in RFC v1, into the DT support and memory-controller MSC
>      patches.
>    - Drop the "clear mask on error" patch.
> 
> Previous versions:
>    v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
>    v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
>    RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
>    RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/
> 
> To: James Morse <james.morse@arm.com>
> To: Rob Herring <robh@kernel.org>
> To: Shanker Donthineni <sdonthineni@nvidia.com>
> To: Ben Horgan <ben.horgan@arm.com>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Catalin Marinas <catalin.marinas@arm.com>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Danilo Krummrich <dakr@kernel.org>
> To: Reinette Chatre <reinette.chatre@intel.com>
> To: Fenghua Yu <fenghuay@nvidia.com>
> To: Jonathan Cameron <jic23@kernel.org>
> To: Bjorn Andersson <andersson@kernel.org>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Gavin Shan <gshan@redhat.com>
> Cc: Andre Przywara <andre.przywara@arm.com>
> Cc: Drew Fustini <fustini@kernel.org>
> Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
> Cc: trilok.soni@oss.qualcomm.com
> Cc: aiqun.yu@oss.qualcomm.com
> Cc: ganapatrao.kulkarni@oss.qualcomm.com
> Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: driver-core@lists.linux.dev
> Cc: devicetree@vger.kernel.org
> Cc: Ping Li <leeonion.muyu@gmail.com>
> 
> ---
> James Morse (2):
>        cacheinfo: Expose the code to generate a cache-id from a device_node
>        arm_mpam: Add device tree support for MSC probing
> 
> Rob Herring (1):
>        dt-bindings: arm: Add MPAM MSC binding
> 
> Shanker Donthineni (1):
>        arm_mpam: Add support for memory controller MSC on DT platforms
> 
> Yin Li (3):
>        arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
>        arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
>        arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
>   .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  62 +++++
>   arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 ++++--
>   drivers/base/cacheinfo.c                           |  17 +-
>   drivers/resctrl/mpam_devices.c                     | 278 +++++++++++++++++++--
>   drivers/resctrl/mpam_internal.h                    |   2 +-
>   include/linux/cacheinfo.h                          |   1 +
>   6 files changed, 389 insertions(+), 43 deletions(-)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
> 
> Best regards,
> --
> Yin Li <yin.li@oss.qualcomm.com>
> 

-- 
Thx and BRs,
Yin


