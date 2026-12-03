Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25134606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uASceIjw;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X9jeE2EE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=; b=uASceIjw1m4pWY
	2Mn2moJtwbpE+xXtEaMR2iTSBCfAcqgyY6EdaREKyzWpRkhiLZyjuhMxy4YXIDqF021HOBW0mJI8C
	94IM1uPPRUET8Ln+BnoR3cXaBwn+8oxRHsF/Ybh6AlKf6eh1BLGfQFrvHlo1KsBOWjvW92VG7VuHx
	SyPAGjAxYnMFg4HuaaIc00giXSqlqVoVCNClQGu/ahCjAL0BIupEdkLzr34dOZe5x6JtDCug4Tlcj
	J6iqwVovqJS9twlHs0GV4qwNcFhwW5VNF50GhPFdyJjDXnuhyIn817t+PJGV23qt8OEFSEH5MtW76
	ai63PXxc2mQ7BHcmA8wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2UQ-0000000DtvV-2RHn;
	Thu, 03 Dec 2026 08:48:30 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2UN-0000000Dtue-2HHZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:48:29 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b6b22be970so5379039b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796287706; x=1796892506; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=X9jeE2EEYhUt+Bm3FljJy72tmPXfMvhuvEi6JeyDIk9XO4ldkwDgp9WEvLXLVeoX/A
         HbWq8+F3wMTjMaFC5THrNOLD0o4ajjG+ljUjAHyIdynzozFs1h/f38ZN1rrxp4luhrUZ
         9xzie03PTo0B24sYiimJrGT3ASpA/mWxmU7dn3N5C6qI7jl8w9MZ+87ZTZuaQOjdfZIR
         MhosrKPo0f0MUlVS1571oDVkqwrsqOgxbT5Oe7d6dIlS9iEfbDRsfDGRohMYbMlXRJXj
         aIuV4s6D0GZb+9vI+2x5qyS/REmYWe9bAI/8zmdqdawftUmfWOIeg4MaIADTlk7o05cJ
         O4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287706; x=1796892506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qwOZzwOkgPjRwNiaVV89gE/f2LMMDY4BQJ/1UJ+ev4=;
        b=DOFXnCEWeYzg4d9ZsFp58ue5PpuEZgDBkvvd2Ij/+ekfs/qezKXkOBGo1s/EliRw5h
         MRCM5VCWIJ43vuSxUp4/P4Iuz3LTfYq/pz6jv953a93X+WnG0Hj7t6xSgGG/tkE09joh
         3ZY/8PeF4lCJq2UpmKFjbAJL1addQClgPJfxPXD5ZZFMQS7PG4vYvDheP1agZTIxlmOH
         DjMx2fTYrYQxhO/7qFhf2t7mtr4BRbfUUpB4Zvcl2M2gJ31oS0HtgBD20+lA23PJg2Zk
         vN578KhpAcZAFgLH2RAfRR7fvYqqgrN34pMaucc0QOx9bwenwne0o4q4lgZyxqGHANjA
         vZKQ==
X-Forwarded-Encrypted: i=1; AL+hErGNGe50HE4MopXimPp/A7NJe0SxmY2HQjJtg32BG3r8TPtgvFzXuEFK/OxpBTmqvIMB6ScZdj5sQ/GDQCs+3FCd@lists.infradead.org
X-Gm-Message-State: APuU4Z+ifRtyT+qsLp2abu/g9E9Jg5frPe6K5dwlEtkhwgrDdfeOVHr4
	tztAoGpyH6KyeqPOZfs7kiTqWJFGSW63uDFxdTHWE1k5rJfV2EUpv3I1j6f15C59FA==
X-Gm-Gg: AZFdTZcNVn8+E9FbTdNzh/1EvuIBgRGmHAnk2vMLepy7lgyYEwGbagd6hIbxeqOeXUz
	yUpQ9RvkyB7ubZ1MJOT0Mu403fGxB+T6Ql/LTyZ5mapmTzfk1TfGhVY5sP52SSaArFhpAns91XN
	/rTPLetIB7ghB89N10QqKmOe3iALb7S8hNTNYgBw1LLSX11zeoLklVnm7jQ61mI/VOsGKMAbf3r
	NCdqoZIIYbS8TKWh5Lf0o1GGfjeFkawV8hD9e7F+cYIaNQ/CUrAYKUmcDIaRK7nzMqwRheP5E/5
	2kaNVx4YlEJq0443jPP+pvmN1Nwn1xjj9k9MBAz5WdZhAAxqfDK23cqrGWJwR6W5JNsit73ekFE
	HJCS0XDyjk80je/y9T9WMl8xy/K3oha9CMjA1h6XA0673Uu+ZoAZoL44k2BXgL/RKeeoeQbvEHj
	043yS2Z+ZZEJI9vVrL1x9aVAglDqC6dEz9X6E0Nv/m6XugbSJem6b7GgmmDqU4xF4I3XJ3IKTa6
	tQ0k0Q74ysgF4jh3O5cvh4hrHknICinhNYgxkr8eo3+5N8V34bRXD/YX+D05Jl8dwY7oCNYhTAp
	y9GstkwcsplwcuJ4nPXykOSye3rQcQfGKCJf5xCPz4ON+9yw+E4WWZyLN7eRzVe9yOqTWQdHwAn
	DFpVSiS/kUlq1DlqtyEE=
X-Received: by 2002:a05:6a20:430d:b0:3ef:ee8a:5201 with SMTP id adf61e73a8af0-4014a276b2amr46356764637.4.1796287706375;
        Thu, 03 Dec 2026 00:48:26 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14786418a12.20.2026.12.03.00.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:48:25 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Thu,  3 Dec 2026 15:48:19 +0700
Message-ID: <20261203084819.3973284-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179628657335.3146.8324183269390775648@kernel.org>
References: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com> <179628657335.3146.8324183269390775648@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_004827_670470_C9997730 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 08:29:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does the FPGA-to-EMAC interface gate also need to be opened when
> f2h_ptp_aux_trig is set?
[...]
> Take an Agilex 5 board with an RGMII or RMII PHY, no
> altr,f2h_ptp_ref_clk, and altr,f2h-ptp-aux-trig set.

The DE25-Nano is such a board. There fpgaintf_en_3 reads 0 through
/dev/mem, and events from the fabric still arrive. So no, fpgaintf_en_3
does not need to be set.

James

