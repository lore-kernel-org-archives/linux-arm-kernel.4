Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1905606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CdCz/avF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qxjks1Zj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=CdCz/avFoFi5TS
	sVoykiwLqvy1cN8Y7UcXMRGgiEONnlcH/g9uGxVj5cJCCMADmlUqknEsp0rXFRJ64OpnkVUYvoSE3
	XgqgCeLPDPFhkl4eA7DdRyo4ysa2kN/gfdQYVCD83M9bMZhrkbclMNIqBVHUoWRtZrVhbR4uzPNvT
	CBQ9Cv9YyqCcPgRhPFSj4oMQYRkeKUrzzQ5fE39HNvB12XpPUgTrUzBJrdWKmwQYR+r2V57/qDixs
	g6AA2XaOfaPEggtM1KiEs2Pq3x4dJfx8tUujXQ2AlwsHHP15sI5CokBIPRhgHdmfE+Q9Tp9VGQ5qZ
	G+W6ARuEIGwXSDvlh1Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae3J-000000070Pf-1LNq;
	Mon, 07 Dec 2026 19:07:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae39-000000070Mr-14QA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:07:05 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0LvK2562554
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 19:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=FK8HIKot/nmLFqLJ
	uGScMIT/aRGd9/xCK3C3Ex0MWH73dyCI5Gt/Eyc/kRUX8Aa+zw1EuVP/Jyx+U4P2
	CtaCIOOxmRBBNGSRgMb4KxOj2N1Cn285VZW7J1EEQOhYP7IxbsXUaujtbTP09nvW
	cthoCKnM7/nHPT1p+mE5KmP68f1SvRoGYARBmXcY3Um/AsfrhPSVxq/uLK6fB0zj
	1PujyQoARRN8jyrIsmCHExeZrqbxQK4vGXZyuG/x1xl79CAYnDjPIJebeA1YLYaW
	MlFgsOsVRxEcYppjrPQpIbcccNC0/W3qwalqzs7Zi5FfM/guZTT6bw9KdePrhXsr
	mM5D1g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsp4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 19:06:58 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1368816b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670417; x=1797275217; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=Qxjks1ZjC/uEejEM9kItj5KliAqKpAtYdOB8P4Ci0lVZTFJYhEaxghSBlhKkCYHdmG
         CJtWVkBuJ16qk6EqgFy6wEgE0JMP9h4JzD6XU+h/c4CKYbf9BRPYqCghE6kQ7yCWabEa
         M05DvDNYwi7GhBcluC6+MDt1Xflex2oXu/p2OccRMZmUt32c2YOQfOT1W2OtQTOJjnnS
         Mv5ERFeZUJni113gROch0pbagyZptP45JzxZeOwb7Ul5DZkQSUt1qO9w01QSBi+DQ2mv
         /tonrNHD4s0R8AC0n+LnqYY1wS83wTJLexX84AgKzK8r2jT0NCLo3ECz+QhtxzH+zv78
         gl5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670417; x=1797275217;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=nILGnMMNKzr7Sfzo7N1I9FP/H4wSbw5K5rr2t2VzYE/x7FuTOXXfikQvnLuPPcl35U
         b61WteB7+q6jWqdiQEdbFcFoGsC7ukQYZof9Rqa/t2dY0OeIMx4mMEzB1EZQUfqYHtF8
         a4jV7gCsYZHVQFTKgSceFdRvl+jH5lclvDF0jhdrIuFvWTQtU+0SRprVTeRf2bfRv3i2
         9EBCllS2Bin57HolJji8jHgKmPQwMCpgyWxaAn1bJTbCeFq+Z4nBYsEHj8kIQpPUymV7
         Ddmg8YH3mwPJUTkjhmnfoDn5YZMh8wL1/mMWH50NpgfsNFZJbd7GJBKJQfj7+TpRS3zI
         MJ+A==
X-Forwarded-Encrypted: i=1; AL+hErEt84jFrgDZiHSX9rrgFqnzowtCNdyY7jsIlO4mGdcqK+ly3TydFsjLaC92OziTir2nLmq7arKKUs2yVDy3kaIU@lists.infradead.org
X-Gm-Message-State: APuU4Z9D7d6U4mDwqN3GmlqK+S7ZLCbwL2KAEj5v105eyzrXYS1YYviq
	wbAWfJrf0PFDF8mH+v+CGs6tvwRw6jkoNvCnJwTiC2q/AY5k235uLoq27jU5Cw7R5GvIr/vLhFd
	gUtLXGbe4Ug2EeymGYdmRUgk98oxZ20LtGbw3wpi+HGkZi3s4cMkdQwNs5NVOyCAISaX3dz9395
	sgrQ==
X-Gm-Gg: AZFdTZcJYh7C3081ToRVUy5HKjitu5Co1sq0/Ugmn88DhLPE2upSQW/0r2r1EtZy0wH
	bsnujCn7zOan3mIyA5X/mUkXkjNOAF7QOxEgvNijT9AWGtiiLMviwEod+GdzwG2Tp2plJcn2sdh
	3s6pTKXha5fRkP96lmJvflz5Vv2rtOD6DGcH/QZ7Tb1BYb1RKRbfk/3MHSZ95zBFp5krPRETx5j
	ZTCfrjaxg9N144PGEHe4F1D4m6SeEgPGLnKzmg2GtwX0gnTUD0b2Xh7qPYvFZHw1GDwScJw/M1+
	UzMEkFn7fe8IUIBDvcfXm75phxkZJ0Nn2m9/5RD5LU03s67LhU+PXBs7Y3dt+vKEC1EjnT2dnms
	AoPh3vcVvstf9FXpnE0VdI8Q5Ly7XwP3wjPSQ0IaxneZweVGI0EATQZx+lwmpOTkorn0jY2q8
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094069b3a.21.1796670416770;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094030b3a.21.1796670416325;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6655589b3a.34.2026.12.07.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 11:06:43 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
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
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <20261207110643.000058e7@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-9-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b1703d2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2Y22e6xi06-A1RESWDQA:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX46hx1mOi94sL
 pcghQH+FW/h6Orvl82LLgNiBI0NjLjLA1yJDrA7hydg03zsbYh48PJ/bltfhuaCUn2ZAC8jRqXm
 cl4U0YMnq6tjkxQLh+LYzvuZlt6c0oVsBiapT7/sIckmzc9LXTu9Qd4PRDNcXouku9m5HmZrDzb
 lQOvdNmufOPs6Y1sB3S2GHMyF+rfd5qxsVVQOXmpC5HV0bsuGFYUs5gh4gPUiEBCzWjRcot1IYM
 CvX4x1dKpT98/BLp42/t2RKd+IG4ld73WAB/NhjK43bYJp0tjxLlJlyTQIHGQizJecEzGA3IQnk
 j1ufDTnaXswdb/QOBtZ3+Oz8vND5C21kTPZhS1333SAozoZU0cif2KiTMSw4e5KcTkUzPRJnA7K
 QyAAUjGn1K8xxr2pSDIn99BHSNBu0vqOAdZ9tBXgdG/tn6vFSbvoRVkEMYGY19Ry5c7wbFUddgo
 5BCI50CwFcyQbqRfz6w==
X-Proofpoint-GUID: wZDjBYN8C94Yo6t7rCzkRVqkIe1pWpkP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfXxk2as0R9mnJ+
 9k4HI6fBEMN2LjRvPLU0arLKv61dhPQPPFKoVahUL01uuHluk8KKjX4mSDlhP7IuR7o7fZIuI8a
 3Qnhw7BMhvF/ZvTufP5pWoyLZT1Vsls=
X-Proofpoint-ORIG-GUID: wZDjBYN8C94Yo6t7rCzkRVqkIe1pWpkP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_110659_457955_B90772F0 
X-CRM114-Status: GOOD (  11.95  )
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

On Fri,  4 Dec 2026 11:57:15 +0000
Steven Price <steven.price@arm.com> wrote:

> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
FWIW given it is so trivial!
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

