Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B92606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 01:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kcX04okn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCaIm9BH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=; b=kcX04okngMALdo
	xDxsIQwVsB6D93xoAM0brpz2TZzhU9r1E4A+gXREyAXOpMNGzlOy0/3bA/M8TAfwruTXwZyFF+3A0
	rXwzznqCKLhNP6St2jyV7QcX02AvomS3iHH5qrSEAMdlQgbRZXRngirLdQkaB7IcLgMKMK/gBJcA4
	Fj67k1xC/+XgxrdqsCw+Xc7mnYBgRyh8JqTvnxPJsHijTZYYYWU0npWL1TudyiH3hO34mGYO4gPZL
	2vKn2MDEEIPtxxCyqXu3wxsonxSVAHzAkpCBRFU++C3GiBN/ZE4WYVbTjPmmUWjaHnfwFtNTxrY3x
	3YsA/Xa/AcQYffcGgZyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfp9g-00000009S3t-03tM;
	Tue, 22 Dec 2026 01:59:08 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfp9d-00000009S3X-1dLF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 01:59:06 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-387486ad5abso666283eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 17:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904744; x=1798509544; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=WCaIm9BHAT84Bm4BYCA6PKfGnb2ZDIctP2h+LVLxf6wsgMbZTnPlzhZQy0YOHLEGVe
         vBInCvrvB4KuqsP9jbK6LD5paj4SmrAS7aj4nXcdIL5f/XzSQJZZkv88ERH+vSFvxq53
         LR0bNuBClO6rlypjqWyEGpf+UtU0CFQ3dRHplL6lWwiuF0/P0nAwEkd5L4z7AMakG+pj
         kt59tQAIDVkE6Y9YUcMQL+WxHfH4CMWBhp1tycf1lHhmK6cCZ9CkjjSX/pgZZ8590nRa
         HdOPlkEfvADXVGMphzcOUKopzlGM8Ay9/Ye6wZOCVl9jcTngZr7HqW+ndikkEnhMDNJg
         xKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904744; x=1798509544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=cwwiIUy1FRsy6zAEj2eOVctrirSoDyq093Y0Gu2cAA/dPzfEjHa2/8sYuXdyRv9DFw
         BHXsLjI445ECa/o4RQQU6CsUgSnQSV6GtFbNq1b9xmXB07/PvnM/5uyNkcxQCsz6YgRJ
         pHAcXtvFvzMAjh1Qih/1GMRBpzMpnuHjA2Gxbldc4fb0eMSBDYnnGdkuwzW45GlHqcgq
         0g8phB5MMuQHsS+mgZ1go/Tju7qP+aszqxahGJPRoBX3Xhu27U54FvUrlAISMjwaMjqw
         s5oaYeeDhKnurQkU9nc6weywGE4k6AxAj2KDb0X4X12J6+/5cle6oEaVliTZsusm9hOX
         ZVPA==
X-Forwarded-Encrypted: i=1; AL+hErG6z9CDxp/ey2ozLf41pDJUZOWGHe6fjGsjL+EVHzLsEUT/8KCziQSmrhz09XUACJXDZHYsqUqobQyoC9N7X2RV@lists.infradead.org
X-Gm-Message-State: AB4q+uGGBfJYvtuTh+/tWcWtfukSP9GHMuBiyNHwnMHUogB6Gn0DO2CQ
	KaFObzlpaIMAdPqYwHh1VMCsMSWJfw/wiTagfct1AhxacM1788n4haQomV1pwG6w
X-Gm-Gg: AZFdTZdnEfNUdm3oA9WvR65yJxRderGtrhyKxS5qCQxiO0QL4ZmKjdifRVjk5p+2Evq
	wHwQk/ryfCPZRzjND7hwwRxA1iTb52xc93AbckYvEXgt280ZUx/zUjIB9if2phYh4z482CpchTq
	QQVsMf+L1oIcem6wezDK0olh+8fM/4lZL2WqmVxu2tM4hN1/joaoog/nIbNWMvm2D7iEuJoGQ+D
	5ccEbpe2Gj0EoMjJB+D+r/wLC6X9QgY3JAYHJkIBGKU3t8WWDUJ27cZxrvv6BWaTuYWIPK202x7
	LMmC6dYmldz4pugt6dUMlk4r2U7EIhN+5DskJM7vME5DlcJqB5epBfY02CA3WyrpVVMjI6viuQE
	K+gmPBu83jv5E3Zj06g4V7wPezYcny9sarbj89VhAocQMFQtnalCsBqGYuE6mOqZL+3ztOMn7rT
	ospCNHn22YJ1o0WbamJDeW3g5oCLm6HN6VIdJW20WPXF1E7A0/PDM91sTA7xSjGQ+OL+JDHmcFy
	DOGi385RLF3fuZEQLCBarBVliN6bX2l1uySDPptgdovVivfH0eBuap5uGtRCdaZQebtGQZ6cMDT
	pCh1Y8FhJRf5p0ukVjIwARM1es8+dh9pOlXu5Zy8ygvmK/8hjWk=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr676741eec.24.1797904743910;
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm30446933eec.13.2026.12.21.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 21 Dec 2026 22:58:42 -0300
Message-ID: <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_175905_565035_33CB97EB 
X-CRM114-Status: GOOD (  10.12  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>  	.context_fault_needs_threaded_irq = true,
>  };

In fc543b428340 as applied, and in next-20261221, these two lines are in
qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
context is the same in both structs, and git apply of this mail on
fc543b428340^ puts it in the first one (offset 27, the other hunks 33
and 37).

So qcom_smmu_500_impl0_data gets the path in icc_init and
qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
to test.

