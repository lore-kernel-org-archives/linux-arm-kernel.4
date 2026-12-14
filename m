Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433C7606BBBF
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iyunv5pQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=be8LzBUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ksf7K2+0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=; b=iyunv5pQMebu32
	kfZ1Dn/UMh87BPm0WfL5e41/iDqqh3e4JhaEUQNUlkOgRPPHyNGQJWTj6P+sCns89mG3REvwN1hnv
	LeYN0AnGrllCfe/7B6fPiFSXTXwbAUmFf+FlEqZWvhQPbWvJiW20cc9CWo/noxMdVOd/GwBJDPfih
	YLkzxnbS3t0kwluxFujfO63dlGrUBnTWzT3Dgeq5MHXlMU0Mnl/Bnt2MuYsH7pFM5eGXV7nRZeHIW
	dGYef84uZla2XJEOHFXIjyORw1w89q+kVNFgeyubssImoAhF1Z7rXQnlwhzRscfkaxK1EvjO/iEur
	qAruuuW5sfChntMH4Mrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7LO-00000007sSK-2lol;
	Mon, 14 Dec 2026 14:48:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7LM-00000007sRS-1KFl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:48:01 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk87h1920301
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=; b=be8LzBUj3dPyr4qq
	nmz6wwBQArN87j8yRLXmMjL4VPoV7Mxb74rCiUAJCyFECjh8dcGfZukXE8AM99yz
	PaY8TY5+joe3O31G2FCCdLsRLApSyF8XuBCfZyf7ZLc0HEEEfVSWK/yapiBmpZQW
	X9JGd4zBTp1ZCUdrAaLBuwfVhzIRHD4ceqqxzbPbGpfdXMwBRrJtgoH5thJPlBMz
	AIeYuz6LJAZYNZ6jWxQKN1R1kvgmn0w6vngxkEiIzvMhY9YgArH3E6zT34soe4fA
	ATyh7H4x/ud9IVQ0PWU/hgkN38ukGU9QMFFD00J3FbqO/UFayFcgDcTvhdQEWWS/
	fZiy8Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989125-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:47:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso4283825ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259679; x=1797864479; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=;
        b=ksf7K2+0SDXdZx27ebQAljW1hd+wzpwPIKqWN25V5s27Yg0AI3rilUtfaPze9N+ZGa
         FSUYOzfJdwdd5XR6yjJZS4YxdKQsOEutDLwqxtNFgtOi6uJAv+w8K0JNf4is+HbDruYv
         4udrku3GR3PJ6Hs4QKM1et5jUNF9VwDpbyY3zg1qVR5E9jv2kCkJxhqLGrxsMkkvxSzu
         kDfT7g+DwYwpuo7u8QBiLP2xl2YaPU82Wf3uuxMn7pBGMNbYqEhaj4jPE4omFt2FleIF
         lXnw1xiCoaeDjq2ucKPVT82+CBmu94Tt6fjtw8UGfxlg4L5+voNQKKUcH69B7JdAWsc5
         nqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259679; x=1797864479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccrS2B0gF7MQk1U5MsgFaYlnZRYyIzH6QdT+ydQD5uU=;
        b=H0MKdSLjAoouUZnwZxuYBixYBOGb5J0LUl23HgA1NfnHjc0PkPp4gireO11Dey15i7
         wk25TXWsBNP0p4Uin6s671xm9Z1k7iK5DDw/24+k1JeQFeym5il3F91ez7D3ONMkA7PC
         WaETauqKoZPsk/xA5tlqmVNBzFT7D16wUo3nJngs5vRoK92aDm9EuCNjIBgPrLM7oMqr
         h+hFya8+SlgEa+4O6mzjwFeN7W8BEXCC2eVteDpLyPaAzb/AVHotw5xgEPIq338rQF7X
         lS5ioGCBeTt4rTx0B5bIOiLx29gBr5fP6RyyydvVfSVq057dxzgzokpw2aHRWmUN6MCV
         0nAg==
X-Forwarded-Encrypted: i=1; AL+hErHoZDfRb0tgpuZ+/7vFSI80U71XN0KA6WYkafK3f2uk+sNkgWV706lwa9UEcsxRPw2W9XnvTBYKlKqHA1fRGeZo@lists.infradead.org
X-Gm-Message-State: AB4q+uFAGDhcx3X4HAtfgKtaiaDO/P+iuDq9/vpqKV/pz36Zz8qGXSx1
	rdb7KDfh4G+dS29nyOGsjl/lb4Z/w2gFtIHWYJL7Qdb17afehhqHPJeGbPkpZLHmTsmNiZGQRI9
	JDUIw2+jZgPxiRw6MvGKCejSd4VCJBITIuvrTNoeMuXrbI/d1jzDP5et75JfORUXHBssrboGkG5
	aGHg==
X-Gm-Gg: AZFdTZeKKMgXtp/gDwDia+YEfzLsWGh/M32EszJmyYRWjUC8yMSGfYe8DGBnxaMwK/m
	74lyEYnTkb6BgD9BMKrXyAqzERa6jbl2jWXhtuG9X2TdANIVSeWLl81mDGv/W3wJymCKd3OzRhy
	tpNKhntBifNI3Ond5waoP0O1nsm5ZbiroCeB5CvxTpxEOCBZP9i67mFI/rCUVcw9JCLrvdx3wSf
	IdqlVa7L6ue3kU8CEeHVvgvnk0GianmO8I+P1S4ajNTMINCKeuapr7+nX6TpZO1HViRrzCIRZ64
	MdFHa8FXdom3w/9YtitlW1wJXzbUOHzEPKFQb+GFOaSldhhgEZPDWn+62JPY5z3DPP1d0hS3sz7
	4b/r/2mxQwjgjeqlrh5n+Vs/cqFOp9NDPSjhjZmR+7ZwjfIQR6dA3AFrfqTEq/AU2PuRxcCkcTh
	/HzlCUNHP7At97qzw5vfl0DV8=
X-Received: by 2002:a17:902:db02:b0:2ed:d1ff:fa8a with SMTP id d9443c01a7336-2f49f53fcf1mr53059235ad.36.1797259678805;
        Mon, 14 Dec 2026 06:47:58 -0800 (PST)
X-Received: by 2002:a17:902:db02:b0:2ed:d1ff:fa8a with SMTP id d9443c01a7336-2f49f53fcf1mr53058775ad.36.1797259678108;
        Mon, 14 Dec 2026 06:47:58 -0800 (PST)
Received: from [10.133.33.53] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9cf91sm46373415ad.66.2026.12.14.06.47.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:47:57 -0800 (PST)
Message-ID: <84ee1d2f-43e0-49c3-8485-665fcf750a7f@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:47:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/7] arm-mpam: Add basic device tree support for
 resctrl
To: Rob Herring <robh@kernel.org>
Cc: James Morse <james.morse@arm.com>,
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
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>
 <20261210160615.GA3224857-robh@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261210160615.GA3224857-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20019f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=jJ73cxiKWNav6IFYtBYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: HjW-QG25DKUC1ZmkCwXBqA46BvLVSW4_
X-Proofpoint-ORIG-GUID: HjW-QG25DKUC1ZmkCwXBqA46BvLVSW4_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXz8veylToQB81
 BHgTqb+0xZAjUmlR6LFkQch6uHDfC7dRehmhVY/GLLxCV4sKf8j4qtbBY9H6uU/SN2qrI+oTNxw
 bzDuYs+/CaBcNgzsAMPIVdPgvLvzrNNfMolL7b/I0mj5yPbFlByjduGDHrKLDaK7r+vGOc9NpWQ
 qp0DmMclxGHjBTePKb62YvN1zLusmkS8+j8NsJRyao/YJfGXXDIi2De4EUryc+31eKYgq8BIQaf
 w8qQBmtPLa4ilxPY5dx2p7hSLB9R/vIrYgCYoswkEieDJ2rfV/VdjoGrUgUMNEVgU0J8+L48/ne
 U1vnn4rpkWt2hO8jSE+knVWxCQy5yxnsD/+5LilJZqpj0OWjvDnGJWTG0ELc6APbP7OaIX9RTn/
 9kzLuFUu1NTY/ngZZWqTD7G9Ye46z4AoHg1zI2BRrSVWXIQ0odcx1WZtsbRDB3kpxK8TriD5x8w
 pYyjuL5uEhYfM8d1S/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX8Pux8RH5pyIR
 tZZGi0fBslQfQtQU34LASG8sz9Xvc6+cprIVsZmNd80HKFyCBUU3686xHjBflykOnBi2OU8YuOp
 pxr4yW05M+RHnM6QPXjdYw8NlCqAjqg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064800_365655_55AABC71 
X-CRM114-Status: GOOD (  22.27  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:06 AM, Rob Herring wrote:
> On Tue, Dec 08, 2026 at 02:03:20PM +0800, Yin Li wrote:
>>
>> Hi Rob, Ben,
>>
>> Gentle reminder for this change.
>> Please let us know if you have any concerns or need additional information.
> 
> Please answer sashiko comments.
> 

Hi Rob,

Thanks for pointing me to the Sashiko review. I've prepared v6 with 
updates to the MPAM MSC binding and its examples. I'll respond to the 
Sashiko comments individually on the v5 thread.

Thanks,
Yin


>>
>> On 11/9/2026 6:05 PM, Yin Li wrote:
>>> Arm Memory System Resource Partitioning and Monitoring (MPAM) with
>>> resctrl requires device tree (DT) support before it can be enabled on
>>> DT-based platforms. This series provides the foundational DT binding and
>>> parsing support for MPAM.
>>>
>>> The verification platform has been updated from Kaanapali to Nord.
>>>
>>> The patches are based on earlier work by James Morse, Shanker Donthineni
>>> and Rob Herring, with fixes and additions on top.
>>>
>>> Standalone fixes to existing mainline code (placed first, independent
>>> of the DT work):
>>> - arm_mpam: fix the RIS index range check
>>> - arm_mpam: fix the MSC MMIO window size (off-by-one)
>>>
>>> Inherited (authorship preserved, with fixes noted in each patch):
>>> - dt-bindings: MPAM MSC binding [1]
>>> - cacheinfo: expose cache-id generation from a device_node [2]
>>> - arm_mpam: device tree support for MSC probing [3]
>>> - arm_mpam: memory controller MSC support on DT platforms [4]
>>>
>>> [1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
>>> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
>>> [3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
>>> [4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace
>>>
>>> The verification platform has been updated from Kaanapali to Nord. The
>>> Nord DTS patch adds MSC nodes for the L2 caches as a local verification
>>> example. The MSC register size is 0x2000, as the Nord platform implements
>>> MPAM registers up to offset 0x1FFF (permitted when MPAMCFG_MBW_PBM is
>>> not implemented).
>>>
>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>> ---
>>> Changes in v5:
>>>     - Restore memory controller MSC support: a concrete platform user
>>>       (DDR egress MSC) has been confirmed and verified on hardware.
>>>     - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
>>>       and add a top-level memory controller MSC example.
>>>     - Switch platform DTS from Kaanapali to Nord.
>>>     - Rebase onto next-20261014.
>>>     - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com
>>>
>>> Changes in v4:
>>>     - Reduce binding to minimal set covering only properties in current
>>>       use: remove RIS child node support, memory controller support,
>>>       arm,mpam-device, cpus and interrupt-names.
>>>     - Drop memory controller MSC patch (no concrete platform user).
>>>     - Drop RIS accessibility patch (no concrete platform user).
>>>     - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
>>>       format; use 0x2000 register size reflecting platform implementation.
>>>     - Rebase onto next-20261014.
>>>     - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com
>>>
>>> Changes since RFC v2:
>>>     - Fold the binding schema/example fixes into the binding patch.
>>>     - Fold the foundling MSC fix into the DT support patch; remove the
>>>       unnecessary parent cache availability check from
>>>       mpam_dt_create_foundling_msc() to keep it consistent with
>>>       mpam_dt_count_msc().
>>>     - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
>>>       prototype in cacheinfo.h.
>>>     - Remove the [Yin Li:] annotation from the cacheinfo patch.
>>>     - Rebase onto next-20260918.
>>>
>>> Changes since RFC v1:
>>>     - Fold fixes to inherited patches into their respective patches with
>>>       [Yin Li: ...] annotations, as requested by Ben and Andre.
>>>     - Move the RIS index range-check and MSC MMIO window size fixes to the
>>>       front as standalone fixes with Fixes: tags.
>>>     - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
>>>       include the access width and are kept as-is.
>>>     - ris_idx: validate range after of_property_read_reg() and keep u8
>>>       downstream, instead of widening the call chain to u64.
>>>     - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
>>>       replace unsigned long with u32.
>>>     - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
>>>       variables from unsigned long to u32.
>>>     - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
>>>       Przywara in RFC v1, into the DT support and memory-controller MSC
>>>       patches.
>>>     - Drop the "clear mask on error" patch.
>>>
>>> Previous versions:
>>>     v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
>>>     v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
>>>     RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
>>>     RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/
>>>
>>> To: James Morse <james.morse@arm.com>
>>> To: Rob Herring <robh@kernel.org>
>>> To: Shanker Donthineni <sdonthineni@nvidia.com>
>>> To: Ben Horgan <ben.horgan@arm.com>
>>> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
>>> To: Conor Dooley <conor+dt@kernel.org>
>>> To: Catalin Marinas <catalin.marinas@arm.com>
>>> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
>>> To: "Rafael J. Wysocki" <rafael@kernel.org>
>>> To: Danilo Krummrich <dakr@kernel.org>
>>> To: Reinette Chatre <reinette.chatre@intel.com>
>>> To: Fenghua Yu <fenghuay@nvidia.com>
>>> To: Jonathan Cameron <jic23@kernel.org>
>>> To: Bjorn Andersson <andersson@kernel.org>
>>> To: Konrad Dybcio <konradybcio@kernel.org>
>>> To: Gavin Shan <gshan@redhat.com>
>>> Cc: Andre Przywara <andre.przywara@arm.com>
>>> Cc: Drew Fustini <fustini@kernel.org>
>>> Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
>>> Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
>>> Cc: trilok.soni@oss.qualcomm.com
>>> Cc: aiqun.yu@oss.qualcomm.com
>>> Cc: ganapatrao.kulkarni@oss.qualcomm.com
>>> Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
>>> Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
>>> Cc: linux-arm-kernel@lists.infradead.org
>>> Cc: linux-arm-msm@vger.kernel.org
>>> Cc: linux-kernel@vger.kernel.org
>>> Cc: driver-core@lists.linux.dev
>>> Cc: devicetree@vger.kernel.org
>>> Cc: Ping Li <leeonion.muyu@gmail.com>
>>>
>>> ---
>>> James Morse (2):
>>>         cacheinfo: Expose the code to generate a cache-id from a device_node
>>>         arm_mpam: Add device tree support for MSC probing
>>>
>>> Rob Herring (1):
>>>         dt-bindings: arm: Add MPAM MSC binding
>>>
>>> Shanker Donthineni (1):
>>>         arm_mpam: Add support for memory controller MSC on DT platforms
>>>
>>> Yin Li (3):
>>>         arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
>>>         arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
>>>         arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
>>>
>>>    .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  62 +++++
>>>    arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 ++++--
>>>    drivers/base/cacheinfo.c                           |  17 +-
>>>    drivers/resctrl/mpam_devices.c                     | 278 +++++++++++++++++++--
>>>    drivers/resctrl/mpam_internal.h                    |   2 +-
>>>    include/linux/cacheinfo.h                          |   1 +
>>>    6 files changed, 389 insertions(+), 43 deletions(-)
>>> ---
>>> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
>>> change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
>>>
>>> Best regards,
>>> --
>>> Yin Li <yin.li@oss.qualcomm.com>
>>>
>>
>> -- 
>> Thx and BRs,
>> Yin
>>

-- 
Thx and BRs,
Yin


