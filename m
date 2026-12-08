Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAB1606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lvmz6qTO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsSdIGuQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=; b=Lvmz6qTO+Jb2+5cFI2OHlerM+5
	SO+1koLMaERMAPETD23OvWkWoluiQmg4qu340sx0K2eZRfjbM7ceU4vDpRtCT/pcaSeRgB8VzVEcT
	XCJ446JxTFIfuhsVBrnSI+wMZtlcd/O6srv9ZoQkxXl7DmenU98DhTB2WljCfGo+51/LmbLCNMN98
	9kRGlvETiPe1tgkZnpKE99ykS9/81KOnfhDJ+GWAMKhDwlyP11hRccLVBD33ybNtZpGZZlrVMIjb8
	WJR+NAcHrFtCi0UNFo8O7DYWGZlJQzwVEP3ebhBjOF8a0RvjLnbJ5DIEeOYvy6pHPfvhPH+UxT+Om
	2v9E6sGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajqK-00000007uEA-36DK;
	Tue, 08 Dec 2026 01:18:08 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajqI-00000007uDg-0kT6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:18:07 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4f4095a7aso31243547b3.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692683; cv=none;
        d=google.com; s=arc-20260327;
        b=Nm/kwohlhy/O23xGmy3Wr7ybchHjuLh4PpkjIau4hGwLExPXMmuw6WNO1oYtnngO9t
         UaX2adiXWM/+D0QOIRmeeUsC/age4xjwUx44HsVrvYro2Cb9zZTsotubCJsxExmX5YUl
         U+u0+XFrfXEyiTFZwHTxX/3gM34dGjKCG5fmHCIKxDJquAfiSNvrIXp+VbfWL9FeSOnQ
         yhgkOprHaoeywRG8pcFf+oGq0UE7DEGuxXWe+BsKIt6eIvSnQxEZ9Ml1B/9bKac0ATlV
         2c3KaDqDdJxgH5rEiPXxR9Mt6iTTeeFdbQyVxh0OMFRKwce95eBYZiFDfXLzdsgtHrLQ
         9ScA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        fh=wGRyvchH04+b2n4rL90Re1ahptsuQLWilAj3tE6ztYk=;
        b=PwN84pMNL1pcolHakEzttgbeb9ALgbVrs+Hc1mafOzvLWXF6nMMknHW3dPXfKz9GKj
         AQlPYuEMXcxtwcFyNgViXwZKqheUbQr60LCe79mtzh6upPtRSkAfIZabxVPJTJgEojSC
         OC3eSYGWpE5wyJnso7B2/yTU6IKYtZqBbJXBF7+utbjbJsOTkdv/hG6lLuEGayX5LeFP
         hTzUe6qdIiY9XbzPLpOq8J17mmshWWlCU4yGKssbQE8mIx64lC7wWtTKKzyKTR43cb4i
         KTz1Fw23R61n9oDr0TPGCiT87I7nBI0RWWdgrVWAIBVt+KpHUfikX5Ul6f2txabQqQUv
         Y/1w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692683; x=1797297483; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=GsSdIGuQQ9iLAaJMKVBRUd8V9CnZZY47+4CHBoFRSNwQ5d4tzpWkLESb1r4wQ58QUF
         dCk6zKxxacGvmLNcfYmoZbGUHjx8ixB5ZSct6R7D5OJN1JcUrCujeQBU+XyF09I/nNIM
         DC417Z257MQnZ3p/TIA4rIlMVWJaZxNrNKwmX/sdSZkL5fYCgUasTP3k9MeSh6TyomX9
         DtrE6c/CHr/CqKkO3Htg4fiPtb9LGk7jAH7eWNfQPmI14+Mv9WRPoDMxwPl1PhD6uVu3
         AceVkcB/RJE4DA9MauW5FykDlKrTHlJ80F1rrZk6hyThZVfv/VvWc20S67tj03L6ub0+
         Y4bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692683; x=1797297483;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=kAKBV8XsKao5HTmv5ZZBR/rsyzYm9TNtr+wvWqxs9LXG5muzojYoMRbq98rsa8dncd
         cNMqf3Le6FivrGB+O7UaGsulzZiZejdQ/8pSTgyMSnsLxj8/FL1mJfllyuYoLUXNsdsT
         O4N/dOtAIxovbQQjM4Zeh/6Ame783fkBjogJ9VvdZJl14mXakbPlitCMfO3sAewQy1sp
         RmqFhxN0cTrgDnyaKXmmBhDRf3eQLA7SxHq3ED5+bRbViqD/jbs7esgMOjuuPY5wBYW9
         wi2hPO7U4oL2HLbb2yu2Dhu2L3b5Sn2pJefrtfFXli9/B+bhsqaE1Ak9XoZTo/9bhmq0
         jIPQ==
X-Forwarded-Encrypted: i=1; AL+hErHUpbsGduZLvEFXBVvw6g8zyW1Hwvj4TXfc1+cnF/I3LUFVgLLNoDnroXeogljvydAgUHob3DgHqO+MKLYXCOkU@lists.infradead.org
X-Gm-Message-State: AB4q+uFmiAC6d8vQuK/SP/CszkxRnzMwh5debon1LjJX5feNbxnahEdN
	M0wIT7fPjL3BDIYM5CjlBClKV+LF3IYMQI2cSZFGECFgsEuQAgdcfBeML3LQgqnzgZ/aHtgBORV
	EVrhaWKDvCbLWc0HBHowB3dVepzgDxhmhB3YQ
X-Gm-Gg: AZFdTZee4YdXDMlb8WIECXCJqIGNoUcDgU+HV+EiCLzkZ9b3B68bLyScbd68xJIBc85
	7i9WcmdcS8WPjuXTbAhW2UwyIoBh6UQDmrcE/l26xRCtvdqiQbOth9bqM67tU3vHdU4Fc/NtHht
	p2swiCAodEMRsnI3qwaoNQ7RrcN26qXz571s4ohJKn6iIKmNEYj+419vpMrjS/lcQeucJGrMAXS
	BtX58F0jdoCPTVwsFoxBb2ZKg/Y6MpZ23nVkGW6cv70xEdw5E4frYTrZNg5ADRzlSxE0Qn4Ah8+
	7gL5Rkr7PcreLqx6czv8ldjQx33jJwHZ/9L913Dy+TsLkcoCn9XWQflbqjGD1hKNz/gGequoOD4
	bdIfet1RNUFUbQWZkBTrNfJt0/MgAx370DfDW35s=
X-Received: by 2002:a05:690c:6383:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b660d4a910mr57487027b3.23.1796692683531; Mon, 07 Dec 2026
 17:18:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
 <20261029231339.9497-3-prasanth.padarthi10@gmail.com> <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
In-Reply-To: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 8 Dec 2026 06:47:52 +0530
X-Gm-Features: Aa3M54qujuW_liqPN9XFEt2evc1lbuJIFrR7ANW0LNCrUweTxMkBVP_berQZOYI
Message-ID: <CAMFFDGjtaDjE2bTMBomcbAue_djGg9RKDz2T1BDqW47CiVh8YQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: joel@jms.id.au, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com, 
	tan.siewert@9elements.com, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org, andrew@lunn.ch
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171806_250960_B20FBB65 
X-CRM114-Status: UNSURE (   7.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thanks for the review, and no need to apologise. You're right that the
cover letter and the patch 2/2 commit message describe the devicetree
in prose. For v11 I'll lead with the platform overview, the use cases,
and what's motivating the upstream work, and keep the technical
description short. I'll add any public product links as Link: tags.

Best regards,
Prasanth

