Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5FF606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ditXotYt;
	dkim=pass (1024-bit key) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lDkzKyh5;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=d7P7OdUl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Subject:Cc:To:From:References:Message-ID:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=; b=ditXotYtXzgdoo
	lXdZ5VDIHlGKnmQv7lKYs0a9V1N9PsNzIY+SXo3hn9KlKWJQquuZCwE1AAWs3GzQQxmqON6MS5Agt
	O89JnqCsZhoDtEfI6px/e5XqpzNLEjTCIgGTTRG7hnTKcpdJtb0GKT2BBbLGpj/+3iIg0diYHO2zz
	16ieH8VaikxSFl1rZI7sgcBi4w67op/Pv0IPFQ77AEKWhWU260HKFb1gLeZAagZhIRAyQpx6BQ2zg
	BcI0KAoDqCnyzGpStLqTeDCX5w+P6xvmrdhWzKhVbvmYv88TUlwAloS4XDoOKuNGSEO3Xy14mCFC5
	ikRMScZ2+C+vzPlGKVdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Gv-00000007Mw0-1YHU;
	Mon, 14 Dec 2026 11:31:13 +0000
Received: from e234-53.smtp-out.ap-northeast-1.amazonses.com ([23.251.234.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Gt-00000007Mvd-2n5L
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:31:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=brar.si; t=1797247867;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=;
	b=lDkzKyh5QE2Cfo5vvVIfrw47i5gjgjZ6IAQK+MBieYI87GPKt6Hvx/bJ6kHHjvtV
	H67oo/ckpNBmcaCz3I0Lfu6Q2PV34qMzawqBQqDJOU2WBSRmoBYHLfZ7FmgONTeXgPL
	cjOEOOMHeVgJvhrGoQmKNOSMaqMJwPE01Dg6pW+8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797247867;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=WIxn/7SAMtHcRaZ7NHc8L/BLs7o+7RbrSPkcXOM4OfE=;
	b=d7P7OdUlx6viWYuWQpQrNvt/ZPZvKonvQvtvRJk53NgPZXAal8cvkgEPBAJonn9j
	gvO6m6yhrrA4FBZjXt5NSSMqDluoeXzvRw0O+6J69fASxO1x4SfY6Wjb8yD2ZNyoBem
	l2QJWnG/a/05ixFoOCNdLPTXr60Hux67rzgIPPUM=
In-Reply-To: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
Message-ID: <010601a2745219ac-a6588ef4-a8a0-4192-af64-e9337368f0fe-000000@ap-northeast-1.amazonses.com>
References: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
X-Pmail-ID: <1797247866852.649c6c954205@brar.si>
From: Ishu Brar <patches@brar.si>
To: will@kernel.org
Cc: robin.murphy@arm.com, joro@8bytes.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, 
	robin.clark@oss.qualcomm.com, konradybcio@kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/arm-smmu-qcom: Add SM7250 support
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 11:31:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.14-23.251.234.53
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_033111_856000_1D9ABA6A 
X-CRM114-Status: UNSURE (   4.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

Gentle ping on this series. Patch 1 has Reviewed-by from Krzysztof
Kozlowski, patch 2 has Acked-by from Konrad Dybcio, no open comments left.

Thanks,
Ishu Brar

