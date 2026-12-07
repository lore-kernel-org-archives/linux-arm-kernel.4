Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E80606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oeBcX5D1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lc08D9Y0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=oeBcX5D1lRQF0+
	tKt937WBrqJk04zwZV90xvHc69Zol6u85vjZN2+K4OqtFbpqXRva6BJPrNrabswdnyYEplWKURzuE
	Jv6ZdQNs3xFotIeYgFZKI4lQc/LsnPz8HG478ylbSTyFfALGuby9VJedbE7i272kdPIQIaFtB9E5h
	MReZ7AO332JvP52EXv4erqxeOphjubsl0e2PVBwWrTPiUyZgA3AhbfjZaNtZEFawoOBYcMI7bwyet
	nGExxJ3F5tdhQ/1hLFGMyNMiUx1rDYBaQsQKi1l4G233FS/sqQw+ggKwDg8qGiPaHOBoHy8ss2jLi
	mrn3leREAMvEDqY2OBnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae1v-00000006zwY-2e2x;
	Mon, 07 Dec 2026 19:05:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae1r-00000006zuK-1XUb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:05:42 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0X8G1128065
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 19:05:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=hWkUCphEcvmcvJ5D
	2BX4wh1Okv7fy6Hl7QV0+O1WLgOf/tUU2SlWqwP3PdmCGeHapUwS2NbgD+nfQZcl
	VlpwzydrlMbaJ3X79yWznF/M1c2uEt11ueShBuI10O5RzmzQmJl3g1F8KT1xqff1
	Xg1llCiYKm6mnN1UJ1QFT1eOqJurUVWElSEqI1JayGRsivBG1NxqrBUqQp/mIGRX
	gapA5ThHT0jGppQgcuojpnv0/j/lSreYhVn26q3FhdjxCC5iNuRhLCxbczOPMYLL
	J1KvlSZqknMWCcCGDHxZjkYiC+cBT2Ll5oXz5wv3PknAITakoE/zKJ3x6e7qP5GE
	X7En3w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt2edh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 19:05:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f14314e32eso27414415ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670337; x=1797275137; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=Lc08D9Y0VUVq3LtCWJ9xfYnSVAsabPcsihzwJL+b69uXtV2+wYbeRAeY+M4XccjDG8
         VUObxb7b4IPKvLVG+eVnJ4p2Gee68jq08kfr5ZgE4tM/jaPEMzZKh6Imea9eF1Dbz23a
         bg3Xg/CXqpaTWQ40Yj6cu8p1EcKO2a4vdXSORebmhelz5Uf7OYpSs6YaVCVnyFPSNwCI
         uWLQCUY2PciWYp/kddov2EJRPTxdD1NG44Pk6FgElf5OWQd0LRA8Xd+wjpqhnfq+reGt
         b1esN2IILkS2zuVOduFQQL8yUdrUxxYuwjijPX1cC1D1i4nSmfyEzT2J0w2Vg70fKYfn
         CqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670337; x=1797275137;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=RE2PKo2Mlza7StNoQULnS1Vwj9UhlWwCrPzGQThAlUySJ8Y7D43ApimDZgg5l9YdOH
         MSF9TvOuW08ZJdBRcZH7SCChxEJP5wdJW9LkQTY5eUXmalzpXmE4PVPiAZoSPa4mcPIv
         hhJcNZNooZ43ABpazsg+O8sbnCTagA3bpANnY3EzFRpnqtArLkzjq+oKXMOUkvJ3YW/h
         T795wSgh3DEUMfxsixGHR/bFsZmYTWqvfcnfl4lfn22J7uWuY9IB9gu73mYRjMhza3Uc
         qKjE2fd72k4Ud1lbDivS63InRDREwQXruMiQuqjcT2BGhdASkPV/8TXCzo42ElKEnrDy
         6qrA==
X-Forwarded-Encrypted: i=1; AL+hErEMhl5SX3KzpIZZTDRDU0ybnuM3AhHyXWfPIInkgXQisItGPgIN+HG8/gQnQZSPHeFmJ3cXBTqte3fl3W4sVuLs@lists.infradead.org
X-Gm-Message-State: AB4q+uHy5uYFHZR910mgDu1YhsEYW/Zy7rBy6mLqcxIHTYbUqyK78zf5
	rKR/2YUEW9Dmb9gDyndx0K+/Xwa0xdGwgc0INAF6AS0gAeBXKn+w+ZT0v9XkaI2U67MgxCzoo1O
	5z4jacbXmvOTrvSzV6ZqPErx9F9dbtofwb9xJbIYAlemLeUIzLSR6WeTe1LtMXhvnH9f9ANGA1a
	ZuZA==
X-Gm-Gg: AZFdTZeMZ+wpFiVK9T2wWKs0T27J1WoqdPkBM8FHY8JEvWVT37+VnKfRd3YG/81o9o7
	fhWKcvsiUfAn1R0AyEXRVCtcBrtMy9EY3r6r0uCHAkJO/2UkoiPrBl2mH3IpTC97O9Gj/jlmVwo
	X8DGWUwvLzMfXr9w0fd9MygcS0nOg31zXrXNPF+r5pMwkxL1mNRBLbg4ajQrin0DOs4vfIIOQ4G
	olx1/6XC9SQ8zACWWGXds07aKXkqFPsWL2pRx//iF4z5EcqeUi3QGSvtv7xof9oICwQhoD0fbrO
	6pLKNRvrgCbG7ER2WxF9as8y1/qbRzpqaOpbyOdQNqJjEkvLzJmBMlIGobCUdnHrG/SsPf9xF+S
	7ViBwyeBA6L2+8/MHYWTaFup6XqlUpGQTmxp7d0C10YKdNmLQmhvBusPGe5uAXhiOnnQVk4H4
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311655ad.35.1796670337371;
        Mon, 07 Dec 2026 11:05:37 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311415ad.35.1796670336960;
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm16837865ad.59.2026.12.07.11.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 11:05:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver
 Upton <oliver.upton@linux.dev>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey
 Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to
 the lower IPA half
Message-ID: <20261207110517.00001ceb@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-8-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX0RL5/wzIY8zN
 3vFj94iocA73ugQZVtVZptdYGrvmZVhlDyUVJElkiDOUQrd5C3xkm1K+m6WRSO9raKYIEB1Mkq5
 MW6Hq+eQRKmXjLKFOioiooLoNtt80qQ=
X-Proofpoint-GUID: 3V3H131RZ6kqz_7JwrX96B2E4t6I7aw3
X-Proofpoint-ORIG-GUID: 3V3H131RZ6kqz_7JwrX96B2E4t6I7aw3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX0Gi78YaXOeOB
 9BU+Xoe3qaHW+fkFsN126kh0y8tOoPIBGebwRwo8GJ8OW4tuAZZgpToGfdsH9M4bEf17iYYHDc6
 +GkrnOYjlitWnLHwKpW8Ij6tb4KB72UB5UKzT/RNzm3QUXmhnrSmTb4D4F39GbKvu5OkwzOgV8f
 irtyZADCpF4Eph4Yz33bMVD+qKf+w7RPOxGnCcpV8PVcHaMa/Y/moSDdTI88OnjwkFomdo/biQy
 Dsi8Wgvqs9bLfTM+zEO23uWPqU9EfT7wa34n+WzJWorJrmyQ3uHJ4I+TcLKYtSYYakqV1qzo4XT
 3s1mtFpTu+0tR6Nc4/XXZogwo4vmkZNW/CEdwgIGh8v/+EXMd91dgs+dN9wRU0OIPBYa5qVygLI
 tQWdhAq9RkZj+L9qu2Pc0C38DYBuaBAhXBpu7USCvnfDd1vAzxzxO98XBkrxeyKk9jf23MUOE9F
 WYEwxgYiQtFn4C4AsGQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b170382 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=d8koIlE_4gfH5wxemY0A:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_110539_734907_5DFB18DE 
X-CRM114-Status: GOOD (  13.76  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 11:57:14 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
With the change you've already agreed to + ideally wrap a bit
longer in the commit message.  

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



