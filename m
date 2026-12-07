Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8FF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNhnSoju;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqvo6URu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=; b=GNhnSojuZqihPN
	7T4KwiwQe+Nei3GKF3Cin2G2oY2OelLD4swChPNQXXqRl1GqaFvaPvNlJO5r5oPAIiEuCukeY5G4s
	HibYN6o404bO+CuVjcjaM3ZBqkKIUHhBEV/SNi7Qgjpt+dlGAFA8jP3BohjMV5D0FXKNkng9LFl7l
	mj4kYB81KaD5rLLKZtMpEfleTkNNdYNVRCQGJGiVuZhbWEH6lLBcwWl0peZYg9ZLEn+J/xhW/8A3r
	kjPfBMKKMlignEcWBJtN/Xx3q+vvT4tq0zfr9W6K6U6szuewPDDn+rJ/Ft+Z5oeHLAAGxyjh8LWda
	nWQrPGkbJqdkMNBgy5Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaelm-000000077V0-2AhT;
	Mon, 07 Dec 2026 19:53:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaelk-000000077Se-03im
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:53:05 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVoU92631815
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 19:53:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=; b=BIsd4VHLe4YZ7vwy
	fFy13orJ+tjfml3NYGdljI+6WBszX5hiJIa3GSxjZT1JGy5N7yTe2Tu//Yd5VHGq
	eBrcOtQg/LiztXEiDzVohqksonVA0rBIE4vyY/7yakUEepv0k06TLNEOEJbPKCLd
	VNJRTIYK4MZwHn2IQF+nscVPrmFhqH4mt8Fzc99phXXa7KqRX/m6keb2KNTaOR9q
	C8AyxUl5WOwIyy4OaajuXx7ys8t/GeZAtyTkpNAfxcFiAmmbj7Q4XRo/uOWLk3Jg
	K+Gm9KDXPDY8wpaoemX11yAZDAD3bAbKBrjxGhQHZQbX8a22fsD04nfPukM0bUqm
	vR07BQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsueu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 19:53:02 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so6985016c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673182; x=1797277982; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=gqvo6URuTtf9nWjg4FEiLRnQfZpJKVrsglZN3Vu9VJfCdK5jKQUQA/Xi7/nush59Rl
         rdrOwwcYxSZlbiDNyq86NS/sM7tiKzM6rsTCRKj2iwdWv87+lC91i2YBGocLuK67BJcL
         mKrMxPA/AmVlx4rcHP5rCvFi5B0JCArGbWPyvPoxxuAa/asx2TmI90ND8EsUVAAcredw
         vnoRfl0xIKkNxU942OzDeOHxTqszPDD6VVSKzlZsGIEI4+ZH7IpWjUE9DRroPSHt9fx3
         diIYlcmYCztYMOnyzh/Xj0nhzcfhp1OqFMTvgTFOn3hUA7UUcs+206zERns27lPBqGbu
         fGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673182; x=1797277982;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=EpXoP6EXqNRX6x/PhuNhOpG3Bf7W95QmP675e7SzZfVD3pdHPFGKQw/n98PKjAEqdo
         Em/d/HAiFvssES+ai+TwyMbIoKTLx5sNzfmgbFVss6zk3CIcCpBGmaDkZ1ZWoT1Vxjmj
         P04F05lHtRT6O0kFHXTnniEblG0z2KAUpBQWwKYAqslM+zcd9S2vh1VzYjZ6Eg8PodOs
         FtfD9PSEhXkJXAsBN9wgF4Abn9GS/Qd+VSCxwu/UJNTrMSyNvo227ouUgFK24px8F0Zb
         e2kZbQITzwXT1Shoqa0AM3uJUUQ0b+mmNl8mfGWWAElooGhEBDl53k2DvX3tnhP6S5RE
         yA5A==
X-Forwarded-Encrypted: i=1; AL+hErErZyhwdcryUfq/r2IW3CUx9YkBAJdHqBTS+zmH8t24IiUnlDho9/V+BLy8dVX54xHWgu2qXzHNW8suQ7SRo0c2@lists.infradead.org
X-Gm-Message-State: APuU4Z/V/D+Kg29H0gbrmGqMXQz+xNcLzPWuO2V6bFzjPT50mvY4iRoA
	DAM+OdximaWrORBnk89ko9eEwuzBKbHn+2uFxxTL6aCyKqYxesN0VEC+IeoYc74UuEV3UMpKPqq
	2105PvUpBZaSbgcqioV9vZ8vQKCSFSphwLi/zgfGQcMm1QJbRjuef/ixlwwdZUngFMYXEkPqEDD
	aMvw==
X-Gm-Gg: AZFdTZfR7o96tmvKlf7uh6f8Y8vTFASk5TJSKL3+4s+6qpB9XQlTk/g+Oa6lBU6r9Dx
	5owbEg6FGWztkx6e6WPdTRpiMJdLu1QzuwCRgjVqP7pD0BOxDrs60ezKi2I7DSBbEUnxQe1fDj2
	Ko5dQEQYwEJvD4r3hL7UcDnit7GlWL0+RmlTblxW01jXVwqv0SyL566lA9fd47cbt/KrF2q+E3N
	4fQGvCdiAgsCu+nlyRMtiPgO4pAdn7ySvZefmA1dDdGiK5zWk1PvcEI0D6B/OWVUU6GGJH1e4P4
	VDRZAzbA5P5BDiZiY0m9aRw9DI6We9aEZRuSMyPLKFT1q2kC3ENU5hdA5qyZ/HP0hru7/ltSdII
	2cMGCyuaOhtliBrvrF6iGiOv6u3QY6GGf9ZwEfsg8oEzGp7VXj98SdRoDLrJWNf/lSs8r6tAh
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895500c88.34.1796673181651;
        Mon, 07 Dec 2026 11:53:01 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895449c88.34.1796673180896;
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm36981763c88.2.2026.12.07.11.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Date: Mon, 7 Dec 2026 11:52:51 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, WeiLin.Chang@arm.com
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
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
        Vishal Annapurve <vannapurve@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
        Venkata Rao
 Kakani <venkata.kakani@oss.qualcomm.com>
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <20261207115251.00007d88@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-12-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-12-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b170e9e cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=aDL7SARVeSkY3_eHlVQA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXy1azPBHZDubu
 cSnVRc8033IlTaMqF4+4w8B67NSeZ+PqulJ3j2NHgYzFzpmt7XDl+jInajb1pFyZB3cFTEt/7L9
 pz4JVVTCsYWPqmOfkOG9go7jISsjw00Z52WgvgMKzwqi2MacgAMSjS9qKmQXNGVtXdf4V6BZk/0
 mPuGQLevS9GmUD3saaKNiNb8zz8vBa5vsAJMQUsOnwwj9UI1VFXpajfM7OcH4GeljKrsd2JXvtY
 xwtG9VVw4bJ1nuOZCTz++8MZDq00bnGTia86gDU2AtBpdD7enWpo+U64tBNRwtFSUlAyAIGifYP
 JLBEIeWT3bG1QPdUdSxSGhgVWl1VioK+pamBcaxb2p5mnNT6wHymLzSN83CVD3n8B7HxZJRqrmM
 Q1NUbMwDJ9JjQ6aJj6hwYy4yZOHCAhon1NwomqP9ED/H0k7kYGWksS+dUlPKosYMsQuo+kXFkiD
 mrqtizFDL9ZojCVoOaQ==
X-Proofpoint-GUID: 6-7UFJTUlYd5jG1kET4qnQW3aAnGAuLV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfXxn9QPeCAvsQy
 XsJy6bCm0vwmqQJsyTxQY4AIlOfSgDvAizPGx5jbQWHlkAKsPZDxLGn+5QatEoS6jySypDniQ0s
 5Mc5WbCJVMSgfG693/REeWDNPFmQVIk=
X-Proofpoint-ORIG-GUID: 6-7UFJTUlYd5jG1kET4qnQW3aAnGAuLV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115304_200584_061D0FEA 
X-CRM114-Status: GOOD (  17.26  )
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

On Fri,  4 Dec 2026 11:57:18 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


Anyhow, I'd been meaning to find time to look at this set for a while
but am glad to say it looks to be in a pretty good state.

Hopefully others agree and next cycle we can all move on to the next one
patch set.

I checked with my colleagues earlier who confirmed we've been testing several
versions of this series. Hopefully they should confirm with an appropriate
tested-by tag. You can take this as an informal 'looks good' to us in
the meantime!

Jonathan


