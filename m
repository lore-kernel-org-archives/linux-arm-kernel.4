Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5355606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wupGMJmX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2h4xm+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=; b=wupGMJmX9YXPOm
	itaMSVzc9XrFLZ85jFUjKeRaQlys0caC8gxuN3jzzHkDLPR3N+NxiUM6tXvMplEFGnTx7zsSuj+yN
	81gctiqQMo/rJGHoEZ6oZvqggSUI2SwLoKyjuB6xQXyc4CUnbstO/PVuO9s1i5w0IpF51bp/wDg9L
	V/0yZSSgWOYQPDVs2UeG8/2W9HvDm7AfThK+tSON6WGIUBG01wI16gdwnsOQG88ucWCBWEuU9rGxk
	8cUXqS8pvcKvomAk/v+Ljo03zXw+zrd/fAbc2h+RVDqahCMunrk46stVdgBzmw6Co6KcLcTabB9ab
	SXhS9vxtb6/Ty6RY0qaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnlg-0000000Gs0q-2V3b;
	Thu, 10 Dec 2026 23:41:44 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnlb-0000000Gryp-0emq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:41:40 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-385d8a00598so409622eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946098; x=1797550898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=;
        b=p2h4xm+bzimQLMy4z58ZUGezIn0jAk//fEgjjpAEtsT3siOiBXx79GgFRCVb/V50AV
         Wd7rcPVj75+FsUs2D0U9A3nhKB+uDSBYFKdhqs6XC2zNcqgbmddaR6UrWSmhgEzLYdRz
         ZxusNuP2clctHj05fyHvF/uleGiaR2OXQT6lIZ0QcMpnd9/ghEs5As8OQaueUmXAWT2F
         YPI8YBkro1Eh0bfAfdjKkh2050Xy0YjdR1fJNH5n0f/QPm2tsGBC4N8bY5/p4W6bNhOj
         5yqn53Ffb/240253xt4f5zpppDVyvsqhe1SyyU4m8NDIQzQR5C7P880RXmWY7LfBfLYB
         rnpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946098; x=1797550898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=;
        b=1dAp2CmmRXD2wmDrl3+1YNu9JD6m9OdStAav6F3trhmwvh3BlqqNRBiQ4IvRakE7Dn
         3WMOwNN3fv4Vew6ZkUz79LtdHDuAyMWHjZ2GAOe6pXrPJq0gC5vhNQ7+pka6GbvEaLM5
         Uzv8kXLC2S+cCEQvGFEAuSXhQmKAKjP/6mwMTCbgWqm3DoM44ZMrKsQBggBr0hZ+mApH
         axJjBrTmVNb9bpRhV7CPRPn6nKitvKh4qlGZM3zeKAgQvxefX2VYZ+5JnIkYXNas5dyI
         PeRq36qSmA/3UPTDbarAOeT90GGwjNjkztjNCBPFQmZdJ64odJnVRR08jULSdiC8Amro
         yjEg==
X-Forwarded-Encrypted: i=1; AL+hErHz5ZiQSgXYKXHCtI2IWcMHqRI08PvcinccqUpNcb0khX8UPI81E7lyXERzVunC0kX19T+owYafRiSyhWOhaS6e@lists.infradead.org
X-Gm-Message-State: AB4q+uEvdCva/MSiH0PaZoVkJOhPkVawSbprDjLOhWrUTjopvrVD0eTZ
	IeGkUUU+auzlWL3p8hzfNgdpUsVhx8sEyXg17EHAy2DuF+Nhiz2HkW++
X-Gm-Gg: AZFdTZd4Ws6extNgXgOai7bB5CV7X00+BomiZ5QpeW23B+lmN4cZ4jsLgv3blYZNs4R
	jQgBFMfFqP2uj34Dtmatjz9oawRHWq0ghqG2GXFsCrC3c5nhC9j1Yr1/XNAH/VM73SRT9mmCndP
	JU44uS+8AV6GKOnjB0+4NKeKJSjs9kz5TZGUOjqk2UOZJ7W1heLO8aTK7VgPG5XFNmT1TEhFXVv
	KmnqFhrq/Bx4hKizpMGQvmJbO6PmHZqV9IKE54KCBKqlm9f/1/IyzoSwR+/DYS89ZA5PZ4KVdgA
	K5qsRjDMLGzGd2LInkoPv2kuQBCCBqKp87R7QbN5ELFOc0lAssxJ95xXUoard5pIgxAhEnFfz/H
	d2JwWIT5T1OwHDoBYyRDojQs0VakplgLNSLRHO6Izw1xI+/6o/+CQyejpeBd8oZEmqggoeSxPJB
	gOGqB4u01YThklRsDlHkBsAlM2hOXr28XlzCXqw3sBp09h6q1iw8mSVaNRLoMwdD2Y3wQP5oYeY
	FIqoV4/P+vqcz+gh6QuWDPCmuflC7BAh8HAw1ShwmwolXG3rOgwpUfm6JiD9exkebHlpZHv+tuq
	IrwRJLkYD1tsya0E6DuN4+PBWXHGYLT+Zoy2R234ki3YxLN7mXYssAIlTB4oHAJk09otw3a6Wt7
	56cEzvXSFgsbrbaJAc+980HiOZ7+9ikOuAtJQSLpcUoL4qLGd16cXPHUBebQvNZGLNIaxpLpD1d
	zP+Ibw1/S5RQHFiuz+PZnprcUqTP6GJQpYACDMzQ==
X-Received: by 2002:a05:7300:72c2:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389e3641c2dmr822885eec.22.1796946098180;
        Thu, 10 Dec 2026 15:41:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/3] PCI: Save Root Port state before resetting it with reset_root_port()
Date: Thu, 10 Dec 2026 15:41:20 -0800
Message-ID: <20261210234128.373447-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_154139_194329_26AD3972 
X-CRM114-Status: GOOD (  12.11  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcibios_reset_secondary_bus() restores the Root Port's config space after
host->reset_root_port(), but doesn't save it first, so it restores
whatever was saved last. For a Root Port that is the state saved when
portdrv probed it, before a device below it was enabled, which turns
memory decoding and bus mastering of the port off again: a function
reset of the device through its parent bus (e.g. pci_reset_function()
on a device whose only reset method is "bus") leaves the device
unreachable.

Save the Root Port's state right before resetting it.

Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports in a platform-specific way")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e2607cc84ff1..50e8e248058a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5100,6 +5100,12 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 	int ret;
 
 	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
+		/*
+		 * The state saved when the port was enumerated or probed may
+		 * predate changes made since, e.g. memory decoding enabled
+		 * once a device below the port was enabled.
+		 */
+		pci_save_state(dev);
 		ret = host->reset_root_port(host, dev);
 		if (ret)
 			pci_err(dev, "Failed to reset Root Port: %d\n", ret);
-- 
2.56.1


