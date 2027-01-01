SuperColliderSynthesiserStatusMonitor : [Object, SmallKansan] {

	openIn { :self :smallKansas :event |
		let textEditor = smallKansas.TextEditor(
			self.title,
			'text/html',
			'---'
		);
		let frame = smallKansas.addFrameWithAnimator(textEditor, event, 1.0) {
			textEditor.setEditorText(
				system.scSynth.isConnected.if {
					Table(
						system.scSynth.status.associations.collect(
							keyAndValue/1
						)
					).htmlString
				} {
					'---'
				}
			)
		};
		textEditor.editable := false;
		frame.outerElement.style.setProperties((height: '14em', width: '18em'));
		frame
	}

	title { :self |
		'SuperCollider Synthesiser Status Monitor'
	}

}
